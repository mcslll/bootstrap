# Bootstrap

Automatically set up a new Mac from scratch.

## TL;DR Run the installer

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/mcslll/bootstrap/mcslll/install.sh)"
```

The installer asks for your password and temporarily enables passwordless sudo
until Homebrew is ready. It installs macOS updates and enables Remote Login.

On a new Mac, GitHub may prompt you twice in the browser. The first prompt
authorizes the SSH key upload. The second removes key-management permissions.

You can re-run the installer. Each run resets the Dock and reapplies your preferences.

## Customization

- `install.sh` — GitHub account, Git identity and repository location
- `Brewfile` — packages and apps
- `preferences.sh` — macOS preferences
- `dock-items.txt` — pinned apps in display order
- `kitty/kitty.conf` and `fish/config.fish` — terminal and shell settings
