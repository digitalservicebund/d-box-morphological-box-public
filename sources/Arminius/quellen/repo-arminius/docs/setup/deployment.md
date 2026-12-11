<!--
SPDX-FileCopyrightText: 2025 BWI GmbH

SPDX-License-Identifier: Apache-2.0
-->

# Deployment

This chapter describes the supported ways of deploying Arminius.

Long-term deployments will be supported by means of the
[helm chart](helmchart.md).

> [!WARNING]
> Arminius is not ready for production use. If you deploy it and federate with
> other servers, Arminius can corrupt the state of the rooms they share.
>
> Some parts of the code assume a development environment. Others are
> unfinished in ways that make a public-facing deployment insecure. Do not
> deploy Arminius where it is reachable from the public internet.

## 📚 Pages

- [Helm Chart](helmchart.md)
- [Reverse Proxy Setup](reverse-proxy.md)
