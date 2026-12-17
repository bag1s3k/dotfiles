# Environment variables
set -gx EDITOR nvim

if status is-interactive
    # Greeting
    set fish_greeting
    fastfetch

    # Shell integrations
    starship init fish | source
    zoxide init --cmd cd fish | source
    fzf --fish | source

    # Navigation
    alias ...='cd ../..'

    # Editors
    alias nv='nvim'
    alias v='vim'

    # Listing
    alias la='eza -la --git'
    alias tree='eza --tree -a'

    # Git
    alias g='git'
    alias gs='g s'
    alias ga='g a'
    alias gc='g c'
    alias gp='g p'
    alias gu='g u'
    alias gl='g l'
    alias gd='g d'
    alias gb='g b'
    alias gch='g ch'
    alias gm='g m'
    alias gcd='cd $(git rev-parse --show-toplevel)'

    # System
    alias logout="command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"

    # Yazi
    function y
        set tmp (mktemp -t "yazi-cwd.XXXXXX")
        command yazi $argv --cwd-file="$tmp"
        if read -z cwd <"$tmp"; and [ "$cwd" != "$PWD" ]; and test -d "$cwd"
            builtin cd -- "$cwd"
        end
        command rm -f -- "$tmp"
    end
end
