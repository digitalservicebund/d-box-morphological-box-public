<!--
SPDX-FileCopyrightText: 2025 BWI GmbH

SPDX-License-Identifier: Apache-2.0
-->

<img src="./.gitlab/assets/logo/BuM-Arminius_Logo.svg" alt="Arminius logo: large black circle with three white, swept wing-like stripes angled up and to the right. Below the circle, the word 'ARMINIUS' appears in widely spaced black capital letters" width="200px" height="auto">

[![pipeline status][badge-pipeline-img]][badge-pipeline-url]
[![contributing guide][badge-contributing-img]][badge-contributing-url]
[![matrix chat][badge-chat-img]][badge-chat-url]
[![watch the talk][badge-talk-img]][badge-talk-url]

**A Matrix homeserver written in Rust, designed for enterprise deployments.**

Arminius is an independent implementation of the [Matrix](https://matrix.org/)
homeserver protocol, developed for
[BundesMessenger](https://www.bundesmessenger.de/) at
[BWI GmbH](https://www.bwi.de/). It focuses on:

- maintainable protocol implementation
- predictable and high-performance operations
- integration with enterprise authentication
- cloud-native and security-oriented infrastructure that scales easily
- permissive open-source licensing

The project also provides a foundation for exploring future development and
integration with Message Layer Security (MLS) and approaches for more
metadata-aware homeserver usage (unlinkability). See the [FAQ](docs/faq.md)
for further information.

> [!important]
> Arminius is under active development. See the
> [FAQ](docs/faq.md) for project goals, compatibility
> and deployment considerations.

## Getting Started

### Documentation

The documentation is built and rendered using mdbook. It consists of:

- Overall Entrypoint [Documentation](https://bundesmessenger.gitlab.io/backend/neo/arminius/arminius)

See [this section](https://bundesmessenger.gitlab.io/backend/neo/arminius/arminius/03-development/documentation.html#running-locally) for running and reading the documentation locally.

### How to Contribute / How to Run

See [CONTRIBUTING.md][badge-contributing-url] for development setup and contribution
guidelines. Report suspected vulnerabilities through the private reporting
process in [SECURITY.md](SECURITY.md) (TODO).

If you're not sure about submitting an issue at
https://gitlab.com/bundesmessenger/backend/neo/arminius/arminius you can start here with your ideas,
criticisms and anything else regarding the direction of development with Arminius:
https://matrix.to/#/#arminius-dev:matrix.org

#### Development and Try-Out Setups

- [Nix Development Setup](https://bundesmessenger.gitlab.io/backend/neo/arminius/arminius/01-setup/01-development/) (requires familiarity with Nix)
- [Kubernetes Development Setup](<>) (TODO)

## License

**Apache-2.0**. Individual files are licensed as MIT or CC0 instead. See the SPDX Identifier of each file.

You can find a copy of each used license in the [LICENSES/](./LICENSES) directory of this repository.

<img src="./.gitlab/assets/mascot/BuM-Arminius_Mascot.png" alt="Arminius mascot; White cartoon crab mascot on a black circle. It has two black eyes, raised claws, and a helmet with wings on its head. The crab looks like Ferris, the Rust mascot" width="48px" height="auto">

[badge-chat-img]: https://img.shields.io/matrix/arminius-dev%3Amatrix.org
[badge-chat-url]: https://matrix.to/#/#arminius-dev:matrix.org
[badge-contributing-img]: https://img.shields.io/badge/contribution-guidelines-86b4aa?style=flat&labelColor=black
[badge-contributing-url]: CONTRIBUTING.md
[badge-pipeline-img]: https://gitlab.com/bundesmessenger/backend/neo/arminius/arminius/badges/main/pipeline.svg
[badge-pipeline-url]: https://gitlab.com/bundesmessenger/backend/neo/arminius/arminius/-/commits/main
[badge-talk-img]: .gitlab/assets/media-ccc-de-talk-badge.svg
[badge-talk-url]: https://media.ccc.de/v/matrix-conference-2026-93687-why-is-there-rust-in-our-matrix
