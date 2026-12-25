# Discoursa Homebrew Tap

Homebrew tap for [Discoursa](https://github.com/AgiMaulana/discoursa) — a local-first social media marketing intelligence suite distributed as both a CLI and a macOS desktop app.

## Install

```sh
brew tap AgiMaulana/discoursa
brew trust --tap agimaulana/discoursa

# CLI (macOS & Linux)
brew install AgiMaulana/discoursa/discoursa

# Desktop GUI (macOS)
brew install --cask AgiMaulana/discoursa/discoursa
```

`brew trust` is needed once. Homebrew refuses to load a formula or cask from a tap that is not in its trust list, and this is not an official tap. See `brew help trust`.

## Upgrade and remove

```sh
# CLI
brew upgrade discoursa
brew uninstall discoursa

# Desktop GUI
brew upgrade --cask discoursa
brew uninstall --cask discoursa
brew uninstall --zap --cask discoursa   # also drops ~/Library/Application Support/ig-scraper
```

## Why the cask clears the quarantine attribute

Discoursa is ad-hoc signed: no Apple Developer ID, no notarization. Homebrew quarantines every cask it downloads, and macOS refuses to launch a quarantined app whose signature it cannot verify, showing:

> Apple could not verify "Discoursa" is free of malware that may harm your Mac or compromise your privacy.

So after installing the app, this cask runs:

```sh
xattr -dr com.apple.quarantine "/Applications/Discoursa.app"
```

### Security notice

That step bypasses Gatekeeper for the installed app. Please install only if you trust [the source](https://github.com/AgiMaulana/discoursa). If you would rather keep Gatekeeper in the loop, take the `.zip` from [the release](https://github.com/AgiMaulana/discoursa/releases/latest) instead and approve the app by hand in **System Settings → Privacy & Security**.

### The honest fix

Notarizing the app with an Apple Developer ID would remove the need for `postflight_steps` above, and would let the plain `.zip` install warning-free as well. Until then the cask does the `xattr` step so users do not have to.

## Packages in this tap

| Type | Name | Description |
| --- | --- | --- |
| Formula | `discoursa` | Local-first social media intelligence & comments scraper CLI (macOS & Linux) |
| Cask | `discoursa` | Local-first social media marketing intelligence desktop app (macOS) |

`Formula/discoursa.rb` and `Casks/discoursa.rb` are generated. Do not edit them here: they are written on every `vX.Y.Z` tag by [`.github/workflows/release.yml`](https://github.com/AgiMaulana/discoursa/blob/main/.github/workflows/release.yml) from [`scripts/homebrew/`](https://github.com/AgiMaulana/discoursa/tree/main/scripts/homebrew).
