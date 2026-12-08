setopt PROMPT_SUBST
autoload -Uz add-zsh-hook add-zle-hook-widget
zmodload zsh/datetime

# Left: user@host ~/path ›   (› is · in normal mode, red when the last command failed)
PROMPT='%B%F{#09f}%n%b%f@%F{#aaa}%m%f %B%~%b %B%(?.%F{#09f}.%F{red})${_prompt_mode} %b%f'
# Right: how long the last command took, git branch
RPROMPT='%F{#888}${_prompt_time}%f${_prompt_git}'

# --- vi mode: prompt symbol + cursor shape (block in normal, bar in insert)
_prompt_mode='›'
_prompt_keymap() {
  if [[ $KEYMAP == vicmd ]]; then
    _prompt_mode='·'; print -n '\e[2 q'
  else
    _prompt_mode='›'; print -n '\e[6 q'
  fi
  zle reset-prompt
}
_prompt_line_init() { _prompt_mode='›'; print -n '\e[6 q'; }
add-zle-hook-widget keymap-select _prompt_keymap
add-zle-hook-widget line-init _prompt_line_init

# --- duration of every command
_prompt_preexec() { _prompt_start=$EPOCHREALTIME; }
_prompt_duration() {
  _prompt_time=
  (( $+_prompt_start )) || return
  local -F t=$(( EPOCHREALTIME - _prompt_start ))
  local -i ms=$(( t * 1000 )) s=$t
  unset _prompt_start
  if   (( t < 1 ));  then _prompt_time="${ms}ms "
  elif (( t < 60 )); then _prompt_time="$(( ms / 1000 )).$(( ms % 1000 / 100 ))s "
  else _prompt_time="$(( s / 60 ))m$(( s % 60 ))s "
  fi
}

# --- git branch, read straight from .git/HEAD (no git process per prompt)
_prompt_branch() {
  _prompt_git=
  local dir=$PWD g head
  while [[ -n $dir ]]; do
    if [[ -e $dir/.git ]]; then
      g=$dir/.git
      if [[ -f $g ]]; then  # worktree/submodule: file contains "gitdir: <path>"
        g=${$(<$g)#gitdir: }
        [[ $g == /* ]] || g=$dir/$g
      fi
      [[ -r $g/HEAD ]] || return
      head=$(<$g/HEAD)
      if [[ $head == ref:* ]]; then head=${head#ref: refs/heads/}; else head=${head[1,7]}; fi
      _prompt_git="on %F{#09f}$head%f"
      return
    fi
    dir=${dir%/*}
  done
}

add-zsh-hook preexec _prompt_preexec
add-zsh-hook precmd _prompt_duration
add-zsh-hook precmd _prompt_branch
add-zsh-hook preexec _prompt_cursor_block
_prompt_cursor_block() { print -n '\e[2 q'; }  # programs you run start with a block cursor

# --- window title
_title_precmd()  { print -Pn "\e]0;%n@%m %~\a"; }
_title_preexec() { print -Pn "\e]0;%n@%m %~ (%20>…>${1//\%/%%}%<<)\a"; }
if [[ $TERM == (alacritty*|foot*|kitty*|rxvt*|screen*|st*|tmux*|wezterm*|xterm*) ]]; then
  add-zsh-hook precmd _title_precmd
  add-zsh-hook preexec _title_preexec
fi
