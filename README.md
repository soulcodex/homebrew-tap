<!-- markdownlint-disable MD033 -->
<h1 align="center">Valado</h1>

<p align="center"><strong>Advisory dependency-boundary checks for your codebase.</strong></p>

<p align="center">
  <a href="https://github.com/soulcodex/valado">
    <img src="https://img.shields.io/badge/project-soulcodex%2Fvalado-2E7D32"
         alt="Valado project">
  </a>
  <a href="#requirements">
    <img src="https://img.shields.io/badge/platforms-macOS%20%7C%20Linux-555"
         alt="macOS and Linux">
  </a>
  <a href="#requirements">
    <img src="https://img.shields.io/badge/architectures-arm64%20%7C%20x86__64-555"
         alt="arm64 and x86_64">
  </a>
</p>
<!-- markdownlint-enable MD033 -->

Homebrew tap for [Valado](https://github.com/soulcodex/valado), an advisory
dependency-boundary CLI. A declared policy states which direct imports each
component may use. Valado reports imports that fall outside that line and does
not enforce policy or modify source.

## Availability

The `valado` formula becomes available after the first Valado release publishes
the release archives it references. Installing with Homebrew requires access to
those archives.

The Valado source repository is private. The project link and release downloads
require access while the repository is private.

## Install

```sh
brew install soulcodex/tap/valado
```

## Requirements

macOS or Linux on arm64 or x86_64.

## Upgrade and uninstall

```sh
brew upgrade soulcodex/tap/valado
brew uninstall soulcodex/tap/valado
```

Remove the tap itself with `brew untap soulcodex/tap`.

## Release integrity

Homebrew pins each release archive by SHA-256 hash. This detects a corrupted or
mismatched download. It does not authenticate the publisher or verify a
signature.

Valado is developed at
[soulcodex/valado](https://github.com/soulcodex/valado).
