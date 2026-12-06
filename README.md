# NuviraHub Homebrew tap

[NuviraHub](https://nuvirahub.dev) is an open-source remote desktop app for Windows, macOS and Linux, with your own server if you want one. This tap installs the macOS app (Apple Silicon and Intel, macOS 13 or later), the same signed and notarized `.dmg` as on the [releases page](https://github.com/nuvira-hub/nuvira/releases):

```sh
brew install --cask nuvira-hub/tap/nuvirahub
```

The app updates itself; `brew upgrade` also works. If you turned on unattended access, turn it off in the app (Remove) before `brew uninstall --cask nuvirahub`. `--zap` also deletes the computer's ID and the settings.

The cask is written by `tools/homebrew-cask.sh` of the [nuvira repository](https://github.com/nuvira-hub/nuvira) at each release. Issues: https://github.com/nuvira-hub/nuvira/issues
