# MacPrune Homebrew tap

[MacPrune](https://macprune.com) finds caches, large files and app leftovers on
your Mac and frees the disk space they take.

## Install

```bash
brew install --cask macprune/tap/macprune
```

Use the full name (`macprune/tap/macprune`): Homebrew then trusts this tap's
cask for you.

## Update

MacPrune updates itself (About, Check for updates). `brew upgrade` leaves it
alone for that reason; to update through Homebrew anyway:

```bash
brew upgrade --cask --greedy macprune
```

## Uninstall

```bash
brew uninstall --cask macprune
```

Add `--zap` to also remove MacPrune's settings, caches and saved scan results
from `~/Library`.

## What is in this repository

Only the cask, `Casks/macprune.rb`. It points at the signed and notarised
disk images that macprune.com serves, with their SHA-256 checksums. The app's
source code is not here.

Questions and support: [macprune.com](https://macprune.com).
