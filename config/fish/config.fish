if status is-interactive
    fish_add_path -g ~/.local/bin
    if test (uname) = Darwin
        fish_add_path -g /opt/homebrew/bin /opt/homebrew/sbin /usr/local/bin
    end
    set -g fish_greeting
    fish_config theme choose catppuccin-mocha
    if type -q starship
        if not set -q STARSHIP_CONFIG; and test -n "$XDG_CONFIG_HOME"
            set -gx STARSHIP_CONFIG "$XDG_CONFIG_HOME/starship.toml"
        end
        starship init fish | source
    end
    if type -q zoxide
        zoxide init fish | source
    end
end
