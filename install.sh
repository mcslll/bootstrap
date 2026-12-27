#!/usr/bin/env bash
set -eu

# The standalone command uses ~/git/bootstrap. A local checkout takes priority.
repo="$HOME/git/bootstrap"
if [ -n "${BASH_SOURCE[0]:-}" ]; then
    repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
fi

usage="Usage: ./install.sh [--config-only] [--reset-config]"
config_only=false
reset=false
for arg in "$@"; do
    case "$arg" in
        --config-only) config_only=true ;;
        --reset-config) reset=true ;;
        -h|--help) echo "$usage"; exit 0 ;;
        *) echo "$usage" >&2; exit 1 ;;
    esac
done

export PATH="$HOME/.local/bin:$PATH"
if [ "$(uname -s)" = Darwin ]; then
    export PATH="/opt/homebrew/bin:$PATH"
fi

if ! "$config_only"; then
    case "$(uname -s)" in
        Darwin)
            if [ -f "$repo/macos/install.sh" ]; then
                bash "$repo/macos/install.sh" "$repo"
            else
                # A new Mac may need command line tools before it can clone.
                script="$(curl -fsSL https://raw.githubusercontent.com/mcslll/bootstrap/mcslll/macos/install.sh)"
                /bin/bash -c "$script" bootstrap "$repo"
            fi
            ;;
        Linux)
            if [ ! -d "$repo" ]; then
                git clone --branch mcslll https://github.com/mcslll/bootstrap.git "$repo"
            fi
            (source "$repo/linux/install.sh")
            ;;
        *) echo "Unsupported system" >&2; exit 1 ;;
    esac
fi

# Generate all requested files before replacing any local configuration.
config="${XDG_CONFIG_HOME:-$HOME/.config}"
mkdir -p "$config/kitty" "$config/fish/themes"
stage="$(mktemp -d "$config/.bootstrap.XXXXXX")"
trap 'rm -r "$stage"' EXIT
files=()

prepare() {
    local file="$1" dest="$config/$1"
    shift
    files+=("$file")
    if [ -L "$dest" ]; then
        if ! [[ "$dest" -ef "$repo/config/$file" || "$(readlink "$dest")" == "$repo/$file" ]]; then
            echo "Keeping external symlink: $dest" >&2
            if "$reset"; then exit 1; fi
            return
        fi
    elif [ -e "$dest" ]; then
        [ -f "$dest" ] || { echo "Expected a file: $dest" >&2; exit 1; }
        "$reset" || return 0
    fi
    "$@" > "$stage/${file##*/}"
    [ -s "$stage/${file##*/}" ] || { echo "Empty configuration: $file" >&2; exit 1; }
}

starship_theme() {
    if starship preset --list | grep -qx catppuccin-powerline; then
        starship preset catppuccin-powerline
    else
        # Ubuntu's Starship 1.22 lacks the preset and newer jj modules.
        curl -fsSL https://raw.githubusercontent.com/starship/starship/v1.23.0/docs/public/presets/toml/catppuccin-powerline.toml
    fi
}

fish_theme() (
    # Older Fish versions read a single palette per theme.
    set -o pipefail
    curl -fsSL https://raw.githubusercontent.com/catppuccin/fish/main/themes/catppuccin-mocha.theme |
        awk '/^\[/ { dark = ($0 == "[dark]"); next } dark { print }'
)

prepare kitty/kitty.conf cat "$repo/config/kitty/kitty.conf"
if [ "$(uname -s)" = Linux ]; then
    prepare kitty/linux.conf cat "$repo/config/kitty/linux.conf"
fi
prepare fish/config.fish cat "$repo/config/fish/config.fish"
prepare kitty/current-theme.conf kitten themes --dump-theme Catppuccin-Mocha
prepare fish/themes/catppuccin-mocha.theme fish_theme
prepare starship.toml starship_theme
for file in "${files[@]}"; do
    src="$stage/${file##*/}"
    dest="$config/$file"
    [ -f "$src" ] || continue
    if [ ! -L "$dest" ] && cmp -s "$src" "$dest"; then continue; fi
    mv -f "$src" "$dest"
done
echo "Open a new kitty window to use Fish and Starship."
