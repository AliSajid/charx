---
title: Compatibility & scope
description: What `charx` does, what it does not do, and the compiler baseline.
---

## Rust version

The published `charx` 1.1.0 documentation lists Rust 1.59.0 as its MSRV (minimum supported Rust version).

If you need to support a different toolchain, verify the crate's current release metadata and CI configuration before setting your project's compiler policy.

## Dependencies

The published 1.1.0 release has no runtime dependencies.

## License

The crate is distributed under the Zero-Clause BSD (0BSD) license. See the repository's `LICENSE` file for the authoritative text.

## What `charx` does

- Provides by-value `char`-taking variants of the ASCII predicate family.
- Makes those predicates directly usable where a `fn(char) -> bool` pattern predicate is expected.
- Mirrors the corresponding standard-library predicate semantics.

## What `charx` does not do

- It does not replace Rust's `char` type.
- It does not add Unicode normalization or Unicode character-property classification.
- It does not parse, validate, or sanitize complete strings.
- It does not make non-ASCII characters ASCII. No crate can do that without changing the data.

## Compatibility rule of thumb

If the question is "does this character satisfy the standard library's ASCII predicate?", `charx` is in scope.

If the question is "what kind of Unicode character is this, linguistically or semantically?", choose a Unicode-aware library or API instead.
