# iebb/homebrew-tap

Official Homebrew tap for [Arbor](https://arbor.ieb.app) — the native Windows 11 File Explorer for macOS.

## Install Arbor

```bash
brew install --cask iebb/tap/arbor
```

## Updates

Arbor updates itself (Arbor › Check for Updates…), so a plain `brew upgrade` skips it.
To upgrade through Homebrew instead:

```bash
brew upgrade --cask --greedy arbor
```

Cask versions and SHA-256 checksums are updated automatically from [iebb/arbor releases](https://github.com/iebb/arbor/releases) via GitHub Actions.
