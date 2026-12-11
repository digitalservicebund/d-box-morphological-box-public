<!--
SPDX-FileCopyrightText: 2025 BWI GmbH

SPDX-License-Identifier: Apache-2.0
-->

# The Arminius Helm Chart

The eventual goal is to have Arminius deployable on Kubernetes.
Therefore, we are currently developing a helm chart.
This helm chart is not production ready, but just the least amount of helm
chart we could write to get something that runs, such that we can start work
on all the tooling around kubernetes that will be necessary.

The application chart lives in `charts/arminius`. The Tilt setup described
below installs NATS, Zitadel and OpenObserve from their upstream charts
(versions pinned in the `Tiltfile`), plus Postgres, the Gateway, and TLS from
the manifests in `tilt/manifests/`. Tilt's values for all charts live in `tilt/`.

## Running the Helm Chart with Kind and Tilt

These instructions assume that you have a Docker daemon running on your system.
Additionally, you'll need kind, tilt, kubernetes, and an array of other packages
which are included in the Nix devshell.

The dev setup serves Matrix, Zitadel and OpenObserve on `matrix.localhost`,
`zitadel.localhost` and `openobserve.localhost`.

Create the kind cluster with [ctlptl](https://github.com/tilt-dev/ctlptl), then use tilt to start the homeserver.
`ctlptl apply` is safe to rerun. The `Tiltfile` refuses to run against any context other than `kind-arminius`.
ctlptl also starts a local image registry, `arminius-registry` on `localhost:5005`, which Tilt pushes the images to.

On Linux, Tilt builds the servers with `cargo` and copies the binaries into the running containers (live reload).
`tilt ci` does not watch files, so live reload never copies the binaries and the servers never become ready.
Run it with full image builds instead: `DISABLE_LIVE_RELOAD=1 tilt ci`.

```bash,ignore
ctlptl apply -f tilt/cluster.yaml
tilt up
```

To log in, we recommend first opening [https://matrix.localhost/\_matrix/federation/v1/version](https://matrix.localhost/_matrix/federation/v1/version) in a browser to create an exception for the self-signed TLS certificate.
Afterwards, you will be able to select the homeserver matrix.localhost on [app.element.io](https://app.element.io).
You can log in with two test accounts, with usernames `test1` and `test2`, the password for either is `Password1!`.

Once Zitadel is up, the `zitadel-bootstrap` resource runs `scripts-dev/zitadel-bootstrap.sh`.
It creates the Zitadel users and the OIDC app that Nuss and Arminius need, and stores their credentials in secrets.
It also creates the two test accounts mentioned above.

If you want to create more accounts, the `scripts-dev/tilt-zitadel.sh` script provides this functionality with the `create-user` subcommand.
If you want to perform more involved Zitadel administration tasks, you can log in to [the dashboard](https://zitadel.localhost/ui/console/) with the username `zitadel-admin@zitadel.zitadel.localhost` and password `Password1!`.

If you want to look at the traces, OpenObserve is started at [openobserve.localhost](https://openobserve.localhost/) with the username `root@example.com` and password `Complexpass#123`.

To delete your cluster again, use the command `ctlptl delete -f tilt/cluster.yaml`.

> [!TIP]
>
> If some containers complain about migrations, the easiest workaround currently is to delete and recreate the cluster with `ctlptl`.
> This will likely stop being necessary once [this epic](https://gitlab.com/groups/bundesmessenger/backend/neo/arminius/-/epics/172) is completed.

### On macOS

There is no native aarch64-darwin container runtime, so the solution on macOS
is generally to run an aarch64-linux VM which you then install kind into.

However, in order to be able to build these images on darwin using the nix
flake, you need to use the [nix-darwin linux builder](https://nix-darwin.github.io/nix-darwin/manual/#opt-nix.linux-builder.enable). If using nix-darwin, see below:

```nix
nix.linux-builder = {
  enable = true;
  config.virtualisation = {
    cores = 6;
    darwin-builder.memorySize = 24 * 1024;
    # The default 20G is not enough: the workspace's target directory alone
    # goes past that.
    darwin-builder.diskSize = 100 * 1024;
  };
};
```

Check it works with `nix build nixpkgs#legacyPackages.aarch64-linux.hello`. The
first `tilt up` then builds the whole Rust workspace inside that VM, which takes
a while; afterwards only changed crates are rebuilt.

## Hacking

Famedly's Helm Chart Guidelines can be found [here](https://github.com/famedly/helm-charts/blob/main/GUIDELINES.md)

Chart values are validated against `charts/arminius/values.schema.json` (JSON Schema Draft-07), generated with `helm schema --draft 7`. After changing `values.yaml` annotations, regenerate the schema and commit the result.

## Troubleshooting, Inspecting Your Cluster

When you have a cluster up and running, you can look at it using `kubectl`.
This is not a complete list of commands available in `kubectl`. kubernetes is
very big and complicated. But if something fails in the previous setup, these
are probably the commands you'd run to figure out what.

### `kubectl get pods`

The command `kubectl get pods` prints all pods which are running on the cluster
in the selected namespace. Resource names are derived from the helm release name, which the
`Tiltfile` pins to `arminius` for the application chart. The Arminius pods should
look like this, alongside the pods of the dependencies (Postgres, NATS, the
Gateway, Zitadel and OpenObserve):

```ignore
NAME                                                       READY   STATUS    RESTARTS        AGE
deploy-arminius-admin-7df7dc99c7-2zkvx                     1/1     Running   1 (5m37s ago)   6m9s
deploy-arminius-client-64bd9f4dd-blzv6                     1/1     Running   1 (5m37s ago)   6m9s
deploy-arminius-federation-input-69484689f4-kdwx5          1/1     Running   1 (5m37s ago)   6m9s
deploy-arminius-federation-output-5c9f8b7d64-w4np2         1/1     Running   1 (5m37s ago)   6m9s
deploy-arminius-nuss-6b8c47d5f9-x2mrt                      1/1     Running   0               6m9s
deploy-arminius-scim-7c4d9f8b56-qk8vn                      1/1     Running   1 (5m37s ago)   6m9s
deploy-arminius-rooms-7d75d8f654-dn2gx                     1/1     Running   2 (5m7s ago)    6m9s
deploy-arminius-rooms-7d75d8f654-pqhwc                     1/1     Running   2 (5m7s ago)    6m9s
deploy-arminius-rooms-7d75d8f654-r7tpz                     1/1     Running   1 (5m37s ago)   6m9s
deploy-arminius-rooms-7d75d8f654-z5skk                     1/1     Running   2 (5m7s ago)    6m9s
```

If the `STATUS` of some pod is not `Running` as expected, you can use the
`kubectl describe pod <NAME>` to inspect the state of your pod, and
`kubectl logs <NAME>` to get logs from it.

### Rootless Container with Podman

If you run kind with rootless Podman, the cluster cannot bind the privileged ports 80 and 443 that the Gateway needs, so lower the unprivileged port start:

```sh
echo 'net.ipv4.ip_unprivileged_port_start=80' | sudo tee /etc/sysctl.d/99-rootless-ports.conf
sudo sysctl --system
```

### Changing the Configuration

Tilt deploys Arminius with the chart in `charts/arminius` and the values in
`tilt/arminius-values.yaml`:

- The Arminius configuration file is the `config` block. Its keys match
  `config.example.yaml`. The chart's `charts/arminius/values.yaml` documents
  which keys the chart sets itself.
- Nuss is configured through the `nuss` block, mostly as environment variables.
- Secrets are referenced under `secrets`.

The dependencies are configured in the other files in `tilt/`
(`nats-values.yaml`, `zitadel-values.yaml`, `openobserve-values.yaml`) and the
manifests in `tilt/manifests/`.

Tilt watches these files. When you save a change, it redeploys the affected
resources, and a change to `config` restarts the Arminius pods. No need to
restart `tilt up`.

# The `dev-services` Helmchart

For `dev-services` an additional Helm-Chart is provided. It provides the same
purpose as the other options for development setups and covers the following
services:

- NATS (for dev purposes)
- A CNPG cluster for Arminius (for dev purposes)
- Single-Node Postgres for Nuss (for dev purposes)
- Zitadel (for dev purposes)
- Gateway API configuration resources
- OpenObserve (for dev purposes)

## Scope of the Dev-Services Helmchart

The Dev-Services shall not be used for production services. It is used for
test deployments.

For flexible integration into local/remote pre-provisioned clusters which
come often with some services by default (like Gateway resources), it's
necessary to make all components in the Dev-Services toggleable.
