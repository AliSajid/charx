# charx documentation

A parody-hyped, technically grounded documentation site for the [`charx`](https://crates.io/crates/charx) Rust crate.

## Run locally

```sh
pnpm install
pnpm run dev
```

## Build

```sh
pnpm run build
pnpm run preview
```

The production site is generated in `dist/`.

## Via mise

From the project root, the docs tasks wrap the commands above:

```sh
mise run docs-dev      # dev server
mise run docs-build    # production build into dist/
mise run docs-preview  # preview the built site
```

## Content map

- `src/content/docs/index.mdx` -- splash page
- `src/content/docs/getting-started.md` -- install and first use
- `src/content/docs/guides/patterns.md` -- practical pattern examples
- `src/content/docs/reference.md` -- exported API inventory
- `src/content/docs/compatibility.md` -- MSRV, license, scope
- `src/content/docs/contributing.md` -- contribution guidance

## Accuracy notes

The content is based on the published `charx` 1.1.0 documentation and the project's public repository. The crate provides by-value variants of the `char::is_ascii*` family so they can be used as `Pattern` predicates. It is not a general Unicode classification library.

- Crate: [crates.io](https://crates.io/crates/charx)
- Rustdoc: [docs.rs](https://docs.rs/charx/1.1.0/charx/)
- Source: [GitHub](https://github.com/AliSajid/charx)

## Version note

The crate API described here is the published 1.1.0 API. Review the upstream project before publishing these docs as the canonical documentation for a newer release.
