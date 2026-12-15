---
title: Installation & first contact
description: Add charx to your Rust project and deploy your first predicate.
---

Welcome, operator. You are approximately thirty seconds away from making a standard-library predicate usable as a pattern. Please remain calm. Or don't. We are not your manager.

## 1. Add the dependency

Add `charx` to your `Cargo.toml`:

```toml
[dependencies]
charx = "1.1"
```

Or use Cargo:

```sh
cargo add charx
```

## 2. Import the predicate

```rust
use charx::is_ascii_digit;
```

## 3. Apply overwhelming pattern energy

```rust
use charx::is_ascii_digit;

fn remove_leading_ascii_digits(input: &str) -> &str {
    input.trim_start_matches(is_ascii_digit)
}

fn main() {
    assert_eq!(remove_leading_ascii_digits("007bond"), "bond");
    assert_eq!(remove_leading_ascii_digits("bond007"), "bond007");
}
```

The important detail: `is_ascii_digit` accepts a `char` by value, matching the predicate shape expected by the pattern API.

## What did we actually install?

A small collection of functions that mirror the standard library's `char::is_ascii*` family while taking `char` instead of `&char`.

That is the entire trick. It is a useful trick. We do not need to pretend it is a distributed computing platform.

## Verify the installation

```sh
cargo check
cargo test
```

If your project compiles, congratulations: your strings are now eligible for a modestly more ergonomic life.
