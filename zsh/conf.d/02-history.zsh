HISTFILE=$XDG_DATA_HOME/zsh/history
[[ -d $HISTFILE:h ]] || mkdir -p $HISTFILE:h

SAVEHIST=100000
HISTSIZE=120000

setopt HIST_FCNTL_LOCK       # safe concurrent writes
setopt INC_APPEND_HISTORY    # save each command right away (other open terminals see it after restart)
setopt EXTENDED_HISTORY      # store timestamp + duration
setopt HIST_IGNORE_ALL_DUPS  # keep only the newest copy of a duplicate
setopt HIST_IGNORE_SPACE     # ' cmd' is not recorded
setopt HIST_REDUCE_BLANKS
setopt HIST_VERIFY           # !! / !$ expand into the line instead of running immediately
