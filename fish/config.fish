starship init fish | source
zoxide init fish | source

set -g fish_greeting

if status is-interactive
# Ctrl+R: search history (vi mode needs per-mode binds)
function fish_user_key_bindings
    bind -M insert \cr history-pager
    bind -M default \cr history-pager
end
# Write history after every command so other tmux panes see it
function _history_merge --on-event fish_postexec
    history --save
    history --merge
end
# Aliases
if [ -f $HOME/.config/fish/alias.fish ]
source $HOME/.config/fish/alias.fish
end   # Commands to run in interactive sessions can go here
end

# bun
set --export BUN_INSTALL "$HOME/.bun"
set --export PATH $BUN_INSTALL/bin $PATH
