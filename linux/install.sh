#!/usr/bin/env bash
set -eu

# Direct invocation uses the same options and configuration as the main entry.
if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
    exec bash "$(dirname "$0")/../install.sh" "$@"
fi

missing=()
for tool in fish kitty starship zoxide curl; do
    command -v "$tool" >/dev/null || missing+=("$tool")
done
command -v fc-list >/dev/null && command -v fc-cache >/dev/null || missing+=(fontconfig)
if ! fc-list : family 2>/dev/null | grep -Fq 'JetBrainsMono Nerd Font Mono'; then
    install_font=true
    command -v xz >/dev/null || missing+=(xz-utils)
else
    install_font=false
fi
if [ "${#missing[@]}" -gt 0 ]; then
    if ! command -v apt-get >/dev/null; then
        echo "Install these packages and rerun: ${missing[*]}" >&2
        exit 1
    fi
    sudo apt-get update
    sudo apt-get install -y "${missing[@]}"
fi

if "$install_font"; then
    fonts="${XDG_DATA_HOME:-$HOME/.local/share}/fonts"
    cache="${XDG_CACHE_HOME:-$HOME/.cache}/bootstrap"
    mkdir -p "$fonts" "$cache"
    cd "$cache"
    curl -fsSLO https://github.com/ryanoasis/nerd-fonts/releases/download/v3.5.1/JetBrainsMono.tar.xz
    echo '04d5e8f903693f9dd13e16f867e994834e681eb3c72c0d337a770dcda09010cf  JetBrainsMono.tar.xz' | sha256sum -c -
    tar -xJf JetBrainsMono.tar.xz -C "$fonts" JetBrainsMonoNerdFontMono-{Regular,Bold,Italic,BoldItalic}.ttf
    fc-cache "$fonts"
fi
