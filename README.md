# Homebrew tap for NotchHub

This is the official [Homebrew](https://brew.sh) tap for [NotchHub](https://github.com/ReVax-2007/NotchHub), a macOS app that turns the camera notch into a tray: AI usage limits for Claude Code, Codex and Antigravity, hidden menu bar items, apps and a file shelf, Now Playing, clipboard history, a calendar and a timer. The cask installs the DMG from the [NotchHub releases page](https://github.com/ReVax-2007/NotchHub/releases) and checks it against the SHA-256 checksum pinned in the cask before installing anything.

Requires macOS 14 Sonoma or later on Apple silicon.

## Install

```bash
brew tap ReVax-2007/notchhub
brew install --cask notchhub
```

Homebrew 7 asks you to trust the tap the first time you tap it:

```bash
brew trust revax-2007/notchhub
```

## First launch

NotchHub is ad-hoc signed, not notarized, and Homebrew quarantines cask downloads, so macOS blocks the first launch once:

- **macOS 15 Sequoia and later:** open NotchHub and click **Done** when macOS says it can't verify it. Then go to **System Settings › Privacy & Security**, click **Open Anyway** next to NotchHub and confirm.
- **macOS 14 Sonoma:** right-click **NotchHub.app** › **Open**, then **Open**.

Or remove the quarantine flag, which skips the prompt. Only do this for software you trust:

```bash
xattr -dr com.apple.quarantine /Applications/NotchHub.app
```

Homebrew's old `--no-quarantine` option no longer exists.

Then quit Ice, Hidden Bar or Bartender if you use one, and follow NotchHub's Setup Checklist. See the [NotchHub README](https://github.com/ReVax-2007/NotchHub#first-launch).

## Upgrade

```bash
brew upgrade --cask notchhub
```

If the tap seems out of date: `brew update && brew upgrade --cask notchhub`. Your settings and permissions carry over.

## Uninstall

To remove NotchHub's Claude Code and Codex hooks, its login item and its privacy permissions as well, first open NotchHub and choose **Settings › General › Uninstall NotchHub…**. Then:

```bash
brew uninstall --cask notchhub          # removes the app, keeps your settings
brew uninstall --cask --zap notchhub    # also deletes its settings and data
```

Both quit NotchHub first, which brings back the menu bar items it was hiding. `--zap` deletes `~/Library/Application Support/NotchHub` and NotchHub's preferences.

## Troubleshooting

| Symptom | Fix |
| --- | --- |
| "Refusing to load cask … from untrusted tap" | `brew trust revax-2007/notchhub` |
| "It seems there is already an App at '/Applications/NotchHub.app'" | Quit NotchHub, then `brew install --cask --force notchhub` |
| macOS says NotchHub can't be opened or verified | See [First launch](#first-launch) |
| "requires an arm64 architecture" | Intel Macs aren't supported by the cask; [build from source](https://github.com/ReVax-2007/NotchHub#option-c-build-from-source) |

## Maintaining this tap

The cask tracks one NotchHub version at a time. After each NotchHub release is published:

1. Set `version` and `sha256` in `Casks/notchhub.rb` (`shasum -a 256 NotchHub-<version>.dmg`).
2. Check it: `brew audit --cask --online revax-2007/notchhub/notchhub`.
3. Try it without touching `/Applications`: `brew install --cask --appdir=/tmp/notchhub-test revax-2007/notchhub/notchhub`, then `brew uninstall --cask notchhub`.
4. Commit and push.
