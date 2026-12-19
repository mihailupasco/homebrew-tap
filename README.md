# mihailupasco/tap

Homebrew formulae for [Fivehour](https://github.com/mihailupasco/fivehour), Claude Code usage
in the macOS menu bar.

```sh
brew install mihailupasco/tap/fivehour
cp -R "$(brew --prefix fivehour)/Fivehour.app" /Applications/
open /Applications/Fivehour.app
```

The formula builds the app on your Mac from source with the Command Line Tools, so macOS
opens it without the "unidentified developer" warning.

## Releasing a new version

1. In `fivehour`, bump `MARKETING_VERSION` in `project.yml`, tag `vX.Y.Z` and push the tag.
2. Here, update `url` and `sha256` in `Formula/fivehour.rb`:

   ```sh
   curl -sL https://github.com/mihailupasco/fivehour/archive/refs/tags/vX.Y.Z.tar.gz | shasum -a 256
   ```
