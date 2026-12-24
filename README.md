# Elixirfuse Homebrew tap

Homebrew casks and formulae for Elixirfuse apps.

## Install

Each command works once that project has published its first release.

| What you get | Command |
|---|---|
| Jasper, the Markdown notes app | `brew install --cask elixirfuse/tap/jasper` |
| hiddengems desktop app | `brew install --cask elixirfuse/tap/hiddengems` |
| `hgem`, the hiddengems command | `brew install elixirfuse/tap/hiddengems` |

## What you need

- **Jasper:** macOS 11 or newer.
- **hiddengems app:** Apple silicon, macOS 13.4 or newer.
- **`hgem`:** Apple silicon with macOS 14 or newer, or 64-bit Intel Linux.

## If macOS blocks an app

An app that Apple has not notarized is blocked on first launch. Open System Settings >
Privacy & Security and choose "Open Anyway".

## How this tap is updated

Each project's release workflow writes its own file in `Casks/` or `Formula/`, with the
version and checksum of that release. Do not edit those files by hand.
