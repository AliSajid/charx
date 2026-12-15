---
title: API reference
description: The complete public function inventory for `charx`.
---

Eleven functions. One coherent idea. A frankly irresponsible amount of confidence.

Every function takes a `char` by value and returns `bool`. Each is the by-value counterpart of the corresponding standard-library `char::is_ascii*` method.

## Function inventory

| Function                | Equivalent standard-library method | Meaning                                 |
| ----------------------- | ---------------------------------- | --------------------------------------- |
| `is_ascii`              | `char::is_ascii`                   | Character is ASCII                      |
| `is_ascii_alphabetic`   | `char::is_ascii_alphabetic`        | Character is an ASCII letter            |
| `is_ascii_alphanumeric` | `char::is_ascii_alphanumeric`      | Character is an ASCII letter or digit   |
| `is_ascii_control`      | `char::is_ascii_control`           | Character is an ASCII control character |
| `is_ascii_digit`        | `char::is_ascii_digit`             | Character is an ASCII decimal digit     |
| `is_ascii_graphic`      | `char::is_ascii_graphic`           | Character is an ASCII graphic character |
| `is_ascii_hexdigit`     | `char::is_ascii_hexdigit`          | Character is an ASCII hexadecimal digit |
| `is_ascii_lowercase`    | `char::is_ascii_lowercase`         | Character is an ASCII lowercase letter  |
| `is_ascii_punctuation`  | `char::is_ascii_punctuation`       | Character is ASCII punctuation          |
| `is_ascii_uppercase`    | `char::is_ascii_uppercase`         | Character is an ASCII uppercase letter  |
| `is_ascii_whitespace`   | `char::is_ascii_whitespace`        | Character is ASCII whitespace           |

## Signature shape

Conceptually, each function has this signature:

```rust
pub fn predicate(c: char) -> bool
```

The actual exported functions use their specific names from the inventory above.

## Why the parameter matters

The standard-library methods take `&self`. Pattern predicate functions are called with a `char`, by value. `charx` supplies the matching function shape, which means you can write:

```rust
"123abc".trim_start_matches(charx::is_ascii_digit)
```

instead of introducing an adapter closure solely to bridge the parameter shape.

## Rustdoc

The generated API documentation is also available on docs.rs:

[`charx` 1.1.0 on docs.rs](https://docs.rs/charx/1.1.0/charx/)
