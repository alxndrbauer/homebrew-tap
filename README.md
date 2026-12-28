# Homebrew Tap for Pi-Desk

Official Homebrew Cask tap for [Pi-Desk](https://github.com/alxndrbauer/pi-desk).

## Install

Add the tap once:

```bash
brew tap alxndrbauer/tap
```

Install the beta release (recommended while Pi-Desk is in public beta):

```bash
brew install --cask --no-quarantine alxndrbauer/tap/pi-desk@beta
```

Or install the standard cask:

```bash
brew install --cask --no-quarantine alxndrbauer/tap/pi-desk
```

`--no-quarantine` skips the Gatekeeper quarantine prompt while the macOS app is ad-hoc signed. If you installed without that flag, run `xattr -cr /Applications/Pi-Desk.app` once.

## Upgrade

```bash
brew upgrade --cask pi-desk@beta
```
