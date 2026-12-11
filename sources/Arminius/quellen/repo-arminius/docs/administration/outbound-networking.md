<!--
SPDX-FileCopyrightText: 2025 BWI GmbH

SPDX-License-Identifier: Apache-2.0
-->

# Outbound Networking

## Outgoing Proxy

Arminius supports using a proxy for all outgoing requests.
To use it, set the configuration value `http_client.proxy_url` to a URL.
We support everything supported by [Reqwest](https://docs.rs/reqwest/latest/reqwest/struct.Proxy.html).

## Custom CA

Arminius supports setting a custom Certificate Authority, for federation.
Set the configuration value `http_client.extra_ca_cert_paths` to a list of filesystem paths which have a PEM-encoded CA certificate.
