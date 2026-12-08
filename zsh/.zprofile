# Login shell only: environment for everything started from this session (X, dwm, dmenu...).
typeset -U path  # no duplicate entries
path=(~/.local/bin $path)

export XINITRC=$XDG_CONFIG_HOME/X11/xinitrc
export TERMINAL=st
export BROWSER=firefox
if (( $+commands[nvim] )); then export EDITOR=nvim; else export EDITOR=vim; fi
export VISUAL=$EDITOR

export PAGER=less
export LESS='-R -F -i'  # keep colours, exit if it fits on one screen, case-insensitive search
export MANPAGER="sh -c 'col -bx | bat -l man -p'"  # coloured man pages
export MANROFFOPT=-c

# xdg-ninja
export CARGO_HOME=$XDG_DATA_HOME/cargo
export GOPATH=$XDG_DATA_HOME/go
export SQLITE_HISTORY=$XDG_CACHE_HOME/sqlite_history
