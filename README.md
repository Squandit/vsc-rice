# vsc-rice

My VS Code setup. Tokyo Night theme, Catppuccin Mocha icons, JetBrainsMono Nerd Font, minimap off, smooth cursor, all the usual stuff.

## What's here

- `settings.json` — the actual config
- `extensions.txt` — every extension I have installed, with versions
- `install.sh` — copies settings and installs extensions for you (macOS)

No `keybindings.json` or snippets, I don't have any set.

## Setup

1. Install the font first: [JetBrainsMono Nerd Font](https://www.nerdfonts.com/font-downloads). Not bundled here, go grab it and install it (double-click each `.ttf`, click Install) before running the script or the editor will fall back to something else and it'll look wrong.
2. Clone this repo.
3. Open a terminal in the folder and run:
   ```
   chmod +x install.sh
   ./install.sh
   ```
   This installs the extensions and copies `settings.json` into your VS Code User folder (`~/Library/Application Support/Code/User`). Your old settings get backed up to `settings.json.bak` first, so nothing's lost.
4. Restart VS Code.

If `code` isn't recognised as a command, open VS Code, hit `Cmd+Shift+P`, run "Shell Command: Install 'code' command in PATH", then try again.

## Manual install

If you'd rather do it by hand: install each extension from `extensions.txt` (strip the `@version` off the end), then copy the contents of `settings.json` into your own `settings.json` (`Cmd+Shift+P` → "Preferences: Open User Settings (JSON)").
