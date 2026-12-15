---
title: Pattern recipes
description: Practical ways to put charx predicates to work in string patterns.
---

The following examples show the kind of small, useful work `charx` is built for. They are recipes, not a manifesto. The manifesto is in the logo.

## Trim leading ASCII digits

```rust
use charx::is_ascii_digit;

let value = "2026-release";
assert_eq!(value.trim_start_matches(is_ascii_digit), "-release");
```

This removes the longest prefix for which the predicate returns `true`.

## Split on ASCII whitespace

```rust
use charx::is_ascii_whitespace;

let words: Vec<_> = "one\ttwo three\nfour"
    .split(is_ascii_whitespace)
    .collect();

assert_eq!(words, ["one", "two", "three", "four"]);
```

Note that splitting on a predicate can produce empty fields when separators are adjacent or at the edges. That is normal `str::split` behavior.

## Trim ASCII punctuation

```rust
use charx::is_ascii_punctuation;

let token = "...rust!!!";
assert_eq!(token.trim_matches(is_ascii_punctuation), "rust");
```

## Split on non-ASCII-alphanumeric boundaries

```rust
use charx::is_ascii_alphanumeric;

let parts: Vec<_> = "charx_1.1!"
    .split(|ch: char| !is_ascii_alphanumeric(ch))
    .filter(|part| !part.is_empty())
    .collect();

assert_eq!(parts, ["charx", "1", "1"]);
```

This example uses a closure because it negates the predicate. The direct function pointer is still available whenever the desired condition is already the predicate itself.

## Use the full predicate family

The crate exposes these functions:

| Function                | What it tests                  |
| ----------------------- | ------------------------------ |
| `is_ascii`              | Whether the character is ASCII |
| `is_ascii_alphabetic`   | ASCII alphabetic characters    |
| `is_ascii_alphanumeric` | ASCII letters or digits        |
| `is_ascii_control`      | ASCII control characters       |
| `is_ascii_digit`        | ASCII decimal digits           |
| `is_ascii_graphic`      | ASCII graphic characters       |
| `is_ascii_hexdigit`     | ASCII hexadecimal digits       |
| `is_ascii_lowercase`    | ASCII lowercase letters        |
| `is_ascii_punctuation`  | ASCII punctuation              |
| `is_ascii_uppercase`    | ASCII uppercase letters        |
| `is_ascii_whitespace`   | ASCII whitespace               |

For exact semantics, consult the Rust standard library documentation for the corresponding `char::is_ascii*` method.

## A boundary worth understanding

These are **ASCII** predicates, not general Unicode character classifiers.

For example, `is_ascii_digit` recognizes ASCII `0` through `9`; it does not mean "any numeral in any writing system." If your input needs Unicode-aware classification, use an API designed for that purpose.

The distinction is not a bug. It is the contract.
