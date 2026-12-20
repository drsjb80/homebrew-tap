# drsjb80/tap

Homebrew formulae by drsjb80.

## tb-unread

The menu-bar helper for the **Unread Menu Bar** Thunderbird add-on: a
coloured envelope in the macOS menu bar that shows when there is new (or
unread) mail. Source: <https://github.com/drsjb80/tb-unread>.

```bash
brew install drsjb80/tap/tb-unread
tb-unread-setup
```

Then install the add-on from addons.thunderbird.net and switch on
**tb-unread** (it may be listed as **Thunderbird**) in **System Settings →
Menu Bar → Allow in the Menu Bar**.

Homebrew builds the helper from source on your Mac, so it needs no Apple
signing or notarization.

To remove it:

```bash
tb-unread-setup --uninstall
brew uninstall tb-unread
```
