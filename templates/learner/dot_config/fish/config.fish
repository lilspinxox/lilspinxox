if status is-interactive
    set -g fish_greeting
    fish_add_path $HOME/.local/bin
    set -gx EDITOR nvim
    set -gx VISUAL nvim

    # Weekly maintenance reminder to build good habits.
    if type -q dev-weekly-maintenance
        dev-weekly-maintenance
    end

    alias ll 'ls -lah'
    alias gs 'git status -sb'
    alias ga 'git add -A'
    alias gc 'git commit'
    alias gp 'git push'
    alias devup 'dev-weekly-maintenance --run'
end
