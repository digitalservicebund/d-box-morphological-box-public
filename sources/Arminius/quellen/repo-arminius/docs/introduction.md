<!--
SPDX-FileCopyrightText: 2025 BWI GmbH

SPDX-License-Identifier: Apache-2.0
-->

<img src="./theme/favicon.svg" style="width: 256px; height: auto;" alt="The Arminius logo. Black and white digital graphic depicting a stylized angel wing">

[![contributing guide][badge-contributing-img]][badge-contributing-url]

# Arminius

Welcome to the documentation for Arminius.

Whether you're looking to [deploy](01-setup/02-deployment/) the project, explore its
[architectural design](architecture/), or [join the development effort](01-setup/01-development/),
this documentation has you covered.

> [!WARNING]
> **Arminius is not yet ready to be used in production.** At its current state,
> deploying it and federating with other rooms could lead to Arminius messing
> up the state of these rooms.
>
> Furthermore, parts of the code currently assume a
> development environment or are unfinished in ways that make it insecure for a
> public-facing deployment. Therefore, **we currently advise against deploying Arminius
> publicly.**

## GitLab

The GitLab repository is:

- [https://gitlab.com/bundesmessenger/backend/neo/arminius/arminius](https://gitlab.com/bundesmessenger/backend/neo/arminius/arminius)
- [Apache-2.0 License](https://gitlab.com/bundesmessenger/backend/neo/arminius/arminius/-/blob/main/LICENSES/Apache-2.0.txt)

## Rustdoc

The rustdoc is also hosted alongside this documentation. It can be found [here](rustdoc/arminius_server_client/index.html).

## Admin OpenAPI

The OpenAPI documentation for the Admin service can be found [here](admin-openapi/index.html)

[badge-contributing-img]: https://img.shields.io/badge/contribution-guidelines-86b4aa?style=flat&labelColor=black
[badge-contributing-url]: https://gitlab.com/bundesmessenger/backend/neo/arminius/arminius/-/blob/main/CONTRIBUTING.md
