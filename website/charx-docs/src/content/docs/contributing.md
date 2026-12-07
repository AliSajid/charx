---
title: Contributing
description: Help keep the tiny ASCII predicate machine in good working order.
---

So, you have chosen to contribute to `charx`. Excellent. The committee has prepared a commemorative tiny hat.

The project is intentionally focused. Contributions should preserve that focus: correctness, compatibility, documentation, tests, and maintainability are all excellent places to help.

## Before opening a pull request

1. Read the repository's `CONTRIBUTING.md`.
2. Check existing issues and pull requests.
3. Keep changes narrowly scoped.
4. Add or update tests when behavior changes.
5. Run the checks used by the repository's CI.

## Useful commands

The repository includes project tooling configuration. Inspect `mise.toml` and the contribution guide for the current canonical task names. As a baseline, Rust projects commonly use:

```sh
cargo fmt --check
cargo clippy --all-targets --all-features -- -D warnings
cargo test --all-targets
```

Use the repository's configured commands if they differ.

## Where to contribute

- **Documentation:** improve examples, explain edge cases, and fix ambiguity.
- **Tests:** cover behavior and ensure the by-value signatures remain usable as patterns.
- **Maintenance:** improve CI, packaging, and release hygiene without expanding the crate's mission unnecessarily.

## The golden rule

A tiny crate is not an invitation to add a sprawling framework. Keep the surface area small, the behavior unsurprising, and the documentation useful.

The hype may be unlimited. The dependency tree should not be.
