# Homebrew tap of MA-TUI

[MA-TUI](https://github.com/RomRider/ma-tui) is Music Assistant in your terminal. On Linux
with x86-64, and from version 2.1.0 on ARM64:

```sh
brew install romrider/tap/ma-tui
brew upgrade ma-tui   # later, for a new version
```

The formula follows new releases by itself within about six hours. To have it look at once,
run the **Update** workflow by hand.

GitHub turns scheduled workflows off after 60 days without a commit. To prevent that, the
workflow makes an empty commit when there has been none for 40 days.
