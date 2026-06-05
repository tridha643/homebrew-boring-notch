# homebrew-boring-notch

Homebrew tap for the [boring.notch fork](https://github.com/tridha643/boring.notch)
(includes the Composio / Pi integrations).

## Install

```bash
brew install --cask tridha643/boring-notch/boring-notch
```

Or tap first, then install:

```bash
brew tap tridha643/boring-notch
brew install --cask boring-notch
```

## Notes

- Requires macOS Sonoma (14) or later, Apple Silicon.
- The app is ad-hoc signed (no Developer ID), so the cask strips the macOS
  quarantine flag on install to avoid the "unidentified developer" Gatekeeper
  prompt.
- Updates are managed by Homebrew (`brew upgrade --cask boring-notch`). The
  cask is updated automatically on each new release of the fork.
