<!--
SPDX-FileCopyrightText: 2022 - Ali Sajid Imami
SPDX-FileCopyrightText: 2022 - Soni L.

SPDX-License-Identifier: 0BSD
-->

# `charx`

`char`-taking variants of Rust's `char::is_ascii*` functions, usable as patterns.

[![crates.io](https://img.shields.io/crates/v/charx.svg)](https://crates.io/crates/charx)
[![GitHub release](https://img.shields.io/github/v/release/AliSajid/charx)](https://github.com/AliSajid/charx/releases)
[![docs.rs](https://img.shields.io/docsrs/charx)](https://docs.rs/charx)
[![License](https://img.shields.io/crates/l/charx)](LICENSE)
[![MSRV](https://img.shields.io/crates/msrv/charx)](#minimum-supported-rust-version)

[![Continuous integration](https://github.com/AliSajid/charx/actions/workflows/ci.yaml/badge.svg)](https://github.com/AliSajid/charx/actions/workflows/ci.yaml)
[![Codecov](https://img.shields.io/codecov/c/github/AliSajid/charx)](https://codecov.io/gh/AliSajid/charx)
[![Codacy](https://app.codacy.com/project/badge/Grade/293d6f6e3e5e4fadb1b88db426462f87)](https://app.codacy.com/gh/AliSajid/charx/dashboard?utm_source=gh&utm_medium=referral&utm_content=&utm_campaign=Badge_grade)
[![CodeFactor](https://img.shields.io/codefactor/grade/github/AliSajid/charx)](https://www.codefactor.io/repository/github/alisajid/charx)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/9684/badge)](https://www.bestpractices.dev/projects/9684)
[![OpenSSF Scorecard](https://img.shields.io/ossf-scorecard/github.com/AliSajid/charx)](https://scorecard.dev/viewer/?uri=github.com/AliSajid/charx)
[![REUSE status](https://api.reuse.software/badge/github.com/AliSajid/charx)](https://api.reuse.software/info/github.com/AliSajid/charx)
[![SourceRank](https://img.shields.io/librariesio/sourcerank/cargo/charx)](https://libraries.io/cargo/charx)

[![Project Status: Active](https://www.repostatus.org/badges/latest/active.svg)](https://www.repostatus.org/#active)
[![OSS Lifecycle](https://img.shields.io/osslifecycle?file_url=https%3A%2F%2Fgithub.com%2FAliSajid%2Fcharx%2Fblob%2Fmain%2FOSSMETADATA)](OSSMETADATA)
[![Commits since latest release](https://img.shields.io/github/commits-since/AliSajid/charx/latest)](https://github.com/AliSajid/charx/commits/main)
[![Created](https://img.shields.io/github/created-at/AliSajid/charx)](https://github.com/AliSajid/charx)

## Why

The `char::is_ascii*` methods (`is_ascii_digit`, `is_ascii_alphabetic`, and so on) take `&self`, while the rest of the `char::is_*` family takes `self`. A function that takes `&char` doesn't match `FnMut(char) -> bool`, so the `is_ascii*` methods can't be passed as patterns to `str` methods like `find`, `split` or `trim_matches`.

`charx` provides the same checks as functions that take `char` by value, so they work wherever a pattern is expected.

## Installation

```sh
cargo add charx
```

## Usage

```rust
// Does not compile: `char::is_ascii_digit` takes `&char`, not `char`.
// let rest = "123abc".trim_start_matches(char::is_ascii_digit);

let rest = "123abc".trim_start_matches(charx::is_ascii_digit);
assert_eq!(rest, "abc");
```

Each function mirrors the `char::is_ascii*` method of the same name. See the [API documentation](https://docs.rs/charx) for the full list.

## Minimum Supported Rust Version

The MSRV is **1.59.0**. It is checked in CI alongside stable, beta and nightly.

## Builds

|         | Stable                                                                                                                                                                  | Beta                                                                                                                                                                | Nightly                                                                                                                                                                   | MSRV (1.59.0)                                                                                                                                                       |
| ------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Linux   | ![Ubuntu x Stable Rust](https://img.shields.io/endpoint?url=https://gist.githubusercontent.com/AliSajid/d52f912107d7609656370db9d741596c/raw/ubuntu-26.04-stable.json)  | ![Ubuntu x Beta Rust](https://img.shields.io/endpoint?url=https://gist.githubusercontent.com/AliSajid/d52f912107d7609656370db9d741596c/raw/ubuntu-26.04-beta.json)  | ![Ubuntu x Nightly Rust](https://img.shields.io/endpoint?url=https://gist.githubusercontent.com/AliSajid/d52f912107d7609656370db9d741596c/raw/ubuntu-26.04-nightly.json)  | ![Ubuntu x MSRV Rust](https://img.shields.io/endpoint?url=https://gist.githubusercontent.com/AliSajid/d52f912107d7609656370db9d741596c/raw/ubuntu-26.04-msrv.json)  |
| Windows | ![Windows x Stable Rust](https://img.shields.io/endpoint?url=https://gist.githubusercontent.com/AliSajid/d52f912107d7609656370db9d741596c/raw/windows-2025-stable.json) | ![Windows x Beta Rust](https://img.shields.io/endpoint?url=https://gist.githubusercontent.com/AliSajid/d52f912107d7609656370db9d741596c/raw/windows-2025-beta.json) | ![Windows x Nightly Rust](https://img.shields.io/endpoint?url=https://gist.githubusercontent.com/AliSajid/d52f912107d7609656370db9d741596c/raw/windows-2025-nightly.json) | ![Windows x MSRV Rust](https://img.shields.io/endpoint?url=https://gist.githubusercontent.com/AliSajid/d52f912107d7609656370db9d741596c/raw/windows-2025-msrv.json) |
| macOS   | ![macOS x Stable Rust](https://img.shields.io/endpoint?url=https://gist.githubusercontent.com/AliSajid/d52f912107d7609656370db9d741596c/raw/macos-26-stable.json)       | ![macOS x Beta Rust](https://img.shields.io/endpoint?url=https://gist.githubusercontent.com/AliSajid/d52f912107d7609656370db9d741596c/raw/macos-26-beta.json)       | ![macOS x Nightly Rust](https://img.shields.io/endpoint?url=https://gist.githubusercontent.com/AliSajid/d52f912107d7609656370db9d741596c/raw/macos-26-nightly.json)       | ![macOS x MSRV Rust](https://img.shields.io/endpoint?url=https://gist.githubusercontent.com/AliSajid/d52f912107d7609656370db9d741596c/raw/macos-26-msrv.json)       |

## Contributing

This is a small crate with a single focus, but contributions are welcome. Please see [CONTRIBUTING.md](CONTRIBUTING.md) for details. This project follows the [Contributor Covenant Code of Conduct](https://www.contributor-covenant.org/).

## License

`charx` is distributed under the Zero Clause BSD license. See [LICENSE](LICENSE) for details.
