# Typhorm

A set of utility functions for creating complex forms.

## Get Started

Import `typhorm` from the `@preview` namespace.

```typst
#import "@preview/typhorm:0.1.0": *
```

![docs](https://raw.githubusercontent.com/ivaquero/typhorm/refs/heads/main/docs/docs.png)

For more details, see [docs.pdf](https://github.com/ivaquero/typhorm/blob/main/docs/docs.pdf).

## Local Development

Clone the [typhorm](https://github.com/ivaquero/typhorm) repository to your `@local` workspace:

- Linux:
  - `$XDG_DATA_HOME/typst/packages/local`
  - `~/.local/share/typst/packages/local`
- macOS: `~/Library/Application Support/typst/packages/local`
- Windows: `%APPDATA%/typst/packages/local`

Import `typhorm` in your document:

```typst
#import "@local/typhorm:0.1.0": *
```

> For development convenience, the local package can keep a fixed version while the implementation changes.

## Package Structure

The package entrypoint is `src/lib.typ`, which re-exports the public API.

- `src/deps.typ`
  Loads shared configuration such as `info.toml`, `names.toml`, and `styles.toml`.
- `src/foundation.typ`
  Holds low-level shared helpers such as font lookup, generic text blocks, grid cell wrapping, and height calculation.
- `src/components.typ`
  Defines reusable form components such as `title-box`, `tab-box`, `body-box`, and `index-box`.
- `src/layouts.typ`
  Defines higher-level layout constructors such as `with-index-box`, `with-index-tab-box`, and other grid-based templates.
- `src/lib.typ`
  Serves as the public entrypoint and central export surface.

## Maintenance Notes

- Keep user-facing exports in `src/lib.typ`.
- Add reusable primitives to `src/foundation.typ` before duplicating logic.
- Add visual building blocks to `src/components.typ`.
- Add page or form layout combinators to `src/layouts.typ`.
