<!-- markdownlint-disable MD033 MD041 -->
<p align="center">
  <a href="https://brew.sh/">
    <img src="https://brew.sh/assets/img/homebrew.svg"
         width="96"
         alt="Homebrew logo: a foaming beer glass">
  </a>
</p>

<h1 align="center">soulcodex tap</h1>

<p align="center">
  <strong>A shared, third-party Homebrew tap for software maintained by
  <a href="https://github.com/soulcodex">soulcodex</a>.</strong>
</p>

<p align="center">
  <a href="https://brew.sh/">Homebrew</a> ·
  <a href="https://docs.brew.sh/Taps">Tap documentation</a> ·
  <a href="https://github.com/soulcodex/homebrew-tap">GitHub</a>
</p>
<!-- markdownlint-enable MD033 MD041 -->

> **Third-party tap.** Not affiliated with or endorsed by Homebrew.

This is a shared repository for Homebrew packages maintained by soulcodex.
Valado is the first planned formula. More formulae and casks will be listed
here as they are published.

## Valado

**Advisory dependency-boundary checks for your codebase.**

A declared policy sets the direct imports each component may use. Valado
reports imports outside that policy. It does not enforce the policy or modify
source.

The planned formula targets macOS and Linux on arm64 and x86_64. The project is
developed at [soulcodex/valado](https://github.com/soulcodex/valado), which may
require access.

### Install

```sh
brew install soulcodex/tap/valado
```

The formula will be published after the first Valado release is verified and
the tap update succeeds. Installation additionally requires release archives
that Homebrew can access.

Valado's release archives must be accessible to Homebrew. Those archives may be
private. Ordinary unauthenticated downloads cannot access private release
archives. Access to the GitHub repository does not by itself make Homebrew
authenticate to them. Access to the archives is required before installation.

### Upgrade and uninstall

```sh
brew upgrade soulcodex/tap/valado
brew uninstall soulcodex/tap/valado
```

Remove the tap itself with `brew untap soulcodex/tap`.

## Release integrity

Homebrew pins each release archive by SHA-256 hash. This detects a corrupted or
mismatched download. It does not authenticate the publisher or verify a
cryptographic signature.
