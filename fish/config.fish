if status is-interactive
    fish_add_path -g ~/.local/bin /opt/homebrew/bin /opt/homebrew/sbin
    set -g fish_greeting
    fish_config theme choose catppuccin-mocha
    if type -q starship
        starship init fish | source
    end
    if type -q zoxide
        zoxide init fish | source
    end
end
