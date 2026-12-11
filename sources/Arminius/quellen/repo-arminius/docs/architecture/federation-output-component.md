<!--
SPDX-FileCopyrightText: 2026 BWI GmbH

SPDX-License-Identifier: Apache-2.0
-->

# Federation Output Component

The federation output service (FOS) is the only component that opens outbound connections to other
homeservers. It does two jobs:

- **Delivering room traffic.** It turns facts the room service publishes into
  Matrix [transactions](https://spec.matrix.org/latest/server-server-api/#transactions)
  of PDUs and EDUs, and sends each one to the homeservers in the room.
- **Making federation queries for other services.** Other Arminius services send
  it internal commands such as `MakeJoinCommand` or `GetProfileCommand`. The FOS
  makes the matching outbound federation request to the remote homeserver and
  answers the command with the result.

The messaging follows the [NATS Messaging Abstraction ADR](../../adrs/nats-abstraction.md):
facts arrive as **events** through `Subscriber`, and queries arrive as
**commands** through `Responder`.

> [!WARNING]
> Run exactly one replica of this service. See [Replicas](#replicas).

## NATS Subjects

The FOS subscribes to the `RoomEventAdded` and `ReadReceiptAdded` events from
[`arminius-lib-room-service-messages`](https://bundesmessenger.gitlab.io/backend/neo/arminius/arminius/rustdoc/arminius_lib_room_service_messages/index.html),
to the `ToDeviceMessagesSent` event from
[`arminius-lib-client-service-messages`](https://bundesmessenger.gitlab.io/backend/neo/arminius/arminius/rustdoc/arminius_lib_client_service_messages/index.html),
and answers the commands in
[`arminius-lib-federation-output-service-messages`](https://bundesmessenger.gitlab.io/backend/neo/arminius/arminius/rustdoc/arminius_lib_federation_output_service_messages/index.html).
Those crates define the subjects.

The delivery stream is internal to this crate. No other service may publish to or consume from it, and
its format can change without notice.

## Overview

```mermaid
flowchart LR
  %% Invisible subgraph to align internal services that communicate with the FOS
	subgraph OtherServices[" "]
		RS([Room service])
		CS([Other services])
	end
	style OtherServices fill:transparent,stroke:none

    subgraph FOS[Federation output service]
        direction LR

        subgraph Delivery[Room traffic]
            direction TB
            P[Projectors]
            TS[(Delivery stream)]
            TB[Transaction bundler]
            TM[TransactionTaskManager<br/>one task per destination]
            W[20 HTTP workers]
            P -- one FederationUnit<br/>per destination --> TS
            TS --> TB --> TM --> W
        end

        subgraph Queries[Federation queries]
            direction TB
            R[Responders<br/>one per command type]
        end

        FC[FederationClient<br/>signing, server discovery,<br/>connection cache]

        W --> FC
        R --> FC
    end

    Remote([Remote homeservers])

    RS -- events --> P
    CS -- commands --> R
    R -. reply .-> CS
    FC -- HTTPS --> Remote
```

Everything that talks to a remote homeserver goes through one
`FederationClient`. It signs the request, resolves the server name, and reuses
connections. The workers and the responders share one connection cache.

## Room Traffic

Room traffic goes through two stages so that each destination is retried on
its own.

### Projectors

There is one projector each for `RoomEventAdded`, `ReadReceiptAdded` and
`ToDeviceMessagesSent`. For each fact, the projector decides who receives it:

- A local event goes to every server in `member_servers` except this one.
- So does an event a joining server submitted to us via `/send_join` and
  similar endpoints. That server is not in the room yet, so we distribute it.
- Any other event from federation goes nowhere. Its sender distributes it.
- A private read receipt goes nowhere.
- A to-device message goes to its recipient's homeserver as an EDU of its own.

The projector then publishes one `FederationUnit` per destination onto the
internal delivery stream. It acknowledges the fact only after every unit is
published. If a publish fails, the fact stays unacknowledged and JetStream
redelivers it. A fact reaches many destinations but is a single message. The
per-destination units make sure one unreachable server does not cause a retry
for all the others.

### Bundler and HTTP Workers

The transaction bundler reads the delivery stream and inserts each unit into
the `TransactionTaskManager`, keyed by destination. The manager:

- collects all waiting units for a destination into one transaction task,
- runs the largest waiting task first,
- runs at most one transaction per destination at a time, and
- acknowledges every message in a task when the remote accepts it, or sends a
  negative acknowledgement for all of them when it does not.

The HTTP workers pull tasks from the manager. A worker that finds no task
sleeps for one second.

```mermaid
sequenceDiagram
    participant RS as Room service
    participant P as Projector
    participant JS as Delivery stream
    participant TM as TransactionTaskManager
    participant W as HTTP worker
    participant H as Remote homeserver

    RS->>P: RoomEventAdded
    loop each destination
        P->>JS: FederationUnit
    end
    P->>RS: ack fact
    JS->>TM: insert(unit, destination)
    W->>TM: get_next_task()
    TM-->>W: transaction for one destination
    W->>H: PUT /_matrix/federation/v1/send/{txnId}
    alt accepted
        W->>TM: complete_task → ack all units
    else failed
        W->>TM: fail_task → nak all units
        JS-->>TM: redelivery (max 5 attempts)
    end
```

## Federation Queries

The FOS answers every command in
`arminius-lib-federation-output-service-messages`. Each command type has its own
responder and its own consumer, and each responder works on up to 10 commands at
once.

To add a command, implement
[`FederationCommand`](https://bundesmessenger.gitlab.io/backend/neo/arminius/arminius/rustdoc/arminius_server_federation_output/responder/trait.FederationCommand.html)
for it and register it in `command_router` in `responder.rs`. The trait says which homeserver to
ask, which request to send, and how to turn the response into the reply.

Each command gets one outbound request with a deadline shorter than the
caller's timeout, so a hung remote cannot trigger a redelivery after the caller
has given up.

The acknowledgement depends on the command's `DELIVERY`:

| Delivery | Acknowledged | A crash before replying |
|---|---|---|
| `AtLeastOnce` (default) | by the reply | redelivers the command, and the remote is asked again |
| `AtMostOnce` | before the request goes out | loses the reply; the remote is not asked twice |

Failures go back to the caller as a `MiscRequestError`. Only
`RemoteServerUnreachable` is worth retrying.

## Replicas

The FOS does not scale horizontally yet. Run exactly one replica.

The projectors and responders are safe to run several times: they use durable
pull consumers from `arminius-lib-nats`, which share their messages between
replicas. The transaction path is not:

- The transaction bundler reads the delivery stream through a push consumer
  with no deliver group. Every replica subscribed to it receives every unit, so
  every remote homeserver gets every PDU and EDU once per replica.
- The rule of one transaction per destination at a time lives in each
  replica's own `TransactionTaskManager`. Replicas do not see each other's
  running transactions, so two of them can send to the same destination at
  once.

A shared pull consumer would fix the first problem, but not the second. Keeping
one transaction in flight per destination across replicas needs a design of its
own.

## Testing

Projector and responder tests use the `arminius-lib-message-bus` mocks and do
not need NATS. The integration tests in [`tests/`](https://gitlab.com/bundesmessenger/backend/neo/arminius/arminius/-/tree/main/crates/servers/arminius-server-federation-output/tests) need NATS and
PostgreSQL.
