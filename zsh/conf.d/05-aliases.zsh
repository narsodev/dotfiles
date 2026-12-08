# Use `< file` to quickly view the contents of any text file.
READNULLCMD=bat

# Aliases

# Type '-' to return to your previous dir.
alias -- -='cd -'

alias ls='eza --group-directories-first --classify=auto'
alias la='ls -a'
alias ll='ls -l --git'
alias l='ll'
alias lla='ll -a'

# sorting files in dir by size
alias lh='du -hsc * | sort -hr'
alias lha='du -hsc * .* | sort -hr'

alias cat='bat'

alias grep='grep --color=auto'

alias mv='mv -v'
alias rm='rm -v'
alias cp='cp -v'

alias bluetooth='bluetuith'
alias android-mount='aft-mtp-mount'
alias android-umount='fusermount -u'

alias c='xclip -selection clipboard'
alias v='xclip -selection clipboard -o'

alias search='find . -iname'

(( $+commands[nvim] )) && alias vim='nvim'

alias -s {css,gradle,html,js,json,md,patch,properties,txt,xml,yml}=bat

# Commands
cd() {
  if (( $+2 )); then
    builtin cd "$@"
    return 0
  fi

  if [ -f "$1" ]; then
    print -P "%F{yellow}cd ${1:h}%f" >&2
    builtin cd "${1:h}"
  else
    builtin cd "${@}"
  fi
}

confirm() {
  print -Pn "zsh: sure you want to run '%F{yellow}${(q)*}%f' [yN]? "
  if read -q; then
    echo
    command "$@"
  else
    echo
    return 1
  fi
}

poweroff()  { confirm systemctl poweroff "$@"; }
reboot()    { confirm systemctl reboot "$@"; }
hibernate() { confirm systemctl hibernate "$@"; }
suspend()   { confirm systemctl suspend "$@"; }
