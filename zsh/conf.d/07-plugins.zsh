eval "$(fnm env --use-on-cd --version-file-strategy=recursive)"

# fzf: Ctrl-R fuzzy history, Ctrl-T pick files, Alt-C jump to folder
if (( $+commands[fzf] )); then
  # cached; regenerated when fzf gets updated
  [[ $XDG_CACHE_HOME/zsh/fzf.zsh -nt $commands[fzf] ]] || fzf --zsh >| $XDG_CACHE_HOME/zsh/fzf.zsh
  source $XDG_CACHE_HOME/zsh/fzf.zsh
fi

# Suggest which package provides a missing command
[[ -r /usr/share/doc/pkgfile/command-not-found.zsh ]] && source /usr/share/doc/pkgfile/command-not-found.zsh

source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
# Must be sourced last.
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
