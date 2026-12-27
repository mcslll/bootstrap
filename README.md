# Bootstrap

Run `./install.sh` from the checkout as your normal user.

- **macOS** sets up an Apple Silicon Mac using `macos/`. It installs updates,
  enables Remote Login, temporarily enables passwordless sudo until Homebrew
  is ready, configures GitHub and Git signing, and reapplies preferences and
  Dock settings on every run.
- **Linux** uses `linux/` to install terminal tools via APT on Ubuntu 26.04
  and install JetBrainsMono Nerd Font Mono if missing.
- **Both** copy `config/` into `~/.config` (or `$XDG_CONFIG_HOME`). Existing
  local files are preserved. You can delete the checkout afterward.

## Repeat runs

| Command | Behavior |
| --- | --- |
| `./install.sh` | Run platform setup and fill in missing terminal files |
| `./install.sh --config-only` | Fill in missing terminal files only |
| `./install.sh --reset-config` | Run platform setup and reset terminal files |
| `./install.sh --config-only --reset-config` | Reset only terminal files |

Reset overwrites local edits to Kitty and Fish configuration, their two themes
and starship.toml, plus kitty/linux.conf on Linux, without backups. External symlinks block reset. Themes depend
on installed versions and upstream sources. Linux skips font setup when
Fontconfig finds JetBrainsMono Nerd Font Mono. Otherwise it downloads and verifies
the official Nerd Fonts archive, installs four styles and leaves the archive in
`${XDG_CACHE_HOME:-~/.cache}/bootstrap/`. Use `--config-only` with
preinstalled tools and fonts on other distributions.

## Linux Kitty shortcuts

Linux Kitty uses the splits layout. H, J, K and L mean left, down, up and right.

| Keys | Action |
| --- | --- |
| Alt + H/J/K/L | Focus a neighboring pane |
| Ctrl + Alt + H/J/K/L | Split in that direction using the current directory |
| Shift + Alt + H/J/K/L | Swap the current pane with its neighbor |
| Alt + 1–9 | Select a tab by position from the left |

Numbers above the tab count target the last tab. Ctrl+Shift+T opens a tab.
These bindings take precedence over Fish's Alt+H, Alt+L and Ctrl+Alt+H.

For existing custom kitty.conf files, add `globinclude ${KITTY_OS}.conf` once
and reload with Ctrl+Shift+F5.

## New Mac

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/mcslll/bootstrap/mcslll/install.sh)"
```

The standalone installer uses `~/git/bootstrap`. GitHub may prompt twice,
first to authorize SSH key upload and then to remove key-management permissions.

## Themes

The installer generates missing themes at install time using Kitty and Starship
presets and downloads the Mocha palette from Catppuccin for Fish. Older Starship
versions use a compatible upstream preset. Internet access is needed on first run.
To refresh a theme, move its file aside and run `./install.sh --config-only`.
