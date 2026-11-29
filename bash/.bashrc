#
# ~/.bashrc
#

# 1. Environment
for d in "$HOME/.local/bin" "$HOME/.cargo/bin"; do
  [[ -d $d && :$PATH: != *":$d:"* ]] && PATH="$d:$PATH"
done
unset d
export EDITOR=kak VISUAL=kak
export PAGER=less LESS="-R" LESSHISTFILE=-
export TERMINAL=alacritty
export DOTFILES="$HOME/dotfiles"
export LANG=en_IN.UTF-8
if command -v bat >/dev/null && command -v col >/dev/null; then
  export MANROFFOPT="-c"
  export MANPAGER="sh -c 'col -bx | bat -l man -p'"
else
  unset MANPAGER MANROFFOPT
  # No bat on servers: color man pages through less terminfo overrides.
  export LESS_TERMCAP_md=$'\e[1;38;5;74m'  # bold headings
  export LESS_TERMCAP_us=$'\e[1;32m'       # underlined text (arguments)
  export LESS_TERMCAP_so=$'\e[01;33m'      # search highlights
  export LESS_TERMCAP_me=$'\e[0m'
  export LESS_TERMCAP_ue=$'\e[0m'
  export LESS_TERMCAP_se=$'\e[0m'
fi

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# 2. ble.sh: Load here, attach at the very end
[[ -r /usr/share/blesh/ble.sh ]] && source /usr/share/blesh/ble.sh --attach=none

# 3. Completions & History
[[ -r /usr/share/bash-completion/bash_completion ]] && . /usr/share/bash-completion/bash_completion

# Plain Bash reads the notification text from history, so no ignorespace here
# (switched to ignoreboth below when ble.sh is loaded)
HISTCONTROL=ignoredups
HISTSIZE=10000
HISTFILESIZE=20000
HISTTIMEFORMAT='%F %T '
shopt -s histappend

# 4. Aliases
if command -v eza >/dev/null; then
  alias ls='eza -al --color=always --group-directories-first --icons=auto'
  alias la='eza -a --color=always --group-directories-first --icons=auto'
  alias ll='eza -l --color=always --group-directories-first --icons=auto'
  alias lt='eza -aT --color=always --group-directories-first --icons=auto'
  alias l.="eza -a | grep -e '^\.'"
else
  alias ls='ls --color=auto'
  alias la='ls -a --color=auto'
  alias ll='ls -l --color=auto'
  alias lt='ls -aR --color=auto'
  alias l.="ls -a | grep -e '^\.'"
fi

alias grep='grep --color=auto'
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

if command -v cachyos-rate-mirrors >/dev/null; then
  alias mirror='sudo cachyos-rate-mirrors'
  if command -v pacman >/dev/null; then
    alias update='sudo cachyos-rate-mirrors && sudo pacman -Syu'
  fi
fi
command -v grub-mkconfig >/dev/null && alias grubup='sudo grub-mkconfig -o /boot/grub/grub.cfg'
if command -v pacman >/dev/null; then
  alias fixpacman='sudo rm /var/lib/pacman/db.lck'
  if command -v expac >/dev/null; then
    alias big="expac -H M '%m\t%n' | sort -h | nl"
    alias rip="expac --timefmt='%Y-%m-%d %T' '%l\t%n %v' | sort | tail -200 | nl"
  fi
  alias gitpkg='pacman -Qq | command grep -c -- "-git$"'

  # Safe cleanup function (no un-argumented pacman calls)
  cleanup() {
    local -a orphans
    mapfile -t orphans < <(pacman -Qtdq 2>/dev/null)
    if (( ${#orphans[@]} )); then
      sudo pacman -Rns "${orphans[@]}"
    else
      echo "No orphaned packages."
    fi
  }
fi

command -v journalctl >/dev/null && alias jctl='journalctl -p 3 -xb'
command -v hwinfo >/dev/null && alias hw='hwinfo --short'
alias psmem='ps auxf | sort -nr -k 4'
alias tarnow='tar -acf'
alias untar='tar -xvf'
command -v wget >/dev/null && alias wget='wget -c'
command -v nc >/dev/null && alias tb='nc termbin.com 9999'

backup() { cp -- "$1" "$1.bak"; }

# pure-bash timers (GNU date)
stopwatch() {
  local start
  start=$(date +%s)
  while :; do
    printf '\r%s' "$(date -u -d "@$(( $(date +%s) - start ))" +%H:%M:%S)"
    sleep 1
  done
}

countdown() {
  local end
  end=$(( $(date +%s) + $1 ))
  while (( end >= $(date +%s) )); do
    printf '\r%s' "$(date -u -d "@$(( end - $(date +%s) ))" +%H:%M:%S)"
    sleep 1
  done
  printf '\nDone!\n'
}

# 5. Notifications for long commands
DONE_MIN_SECONDS=10
DONE_EXCLUDE='^(sudo +)?(vi|vim|vimdiff|nvim|nano|kak|less|man|ssh|top|htop|btop|tmux|watch|jctl|journalctl)( |$)'

# Pure Bash regex for niri (no jq dependency needed)
__done_window() {
  if [[ $NIRI_SOCKET ]] && command -v niri >/dev/null; then
    local out re
    out=$(niri msg --json focused-window 2>/dev/null) || return
    re='"id"[[:space:]]*:[[:space:]]*([0-9]+)'
    [[ $out =~ $re ]] && printf '%s\n' "${BASH_REMATCH[1]}"
  fi
}

__done_focused() {   # uses $__done_before, the window that had focus at start
  [[ $__done_before && $__done_before == "$(__done_window)" ]] || return 1
  [[ -z $TMUX ]] || [[ $(tmux display-message -p -t "$TMUX_PANE" '#{&&:#{session_attached},#{window_active}}') == 1 ]]
}

__done_duration() {  # $1 = seconds
  (( $1 >= 3600 )) && printf '%dh' $(( $1 / 3600 ))
  (( $1 % 3600 >= 60 )) && printf '%dm' $(( $1 % 3600 / 60 ))
  (( $1 > 0 && $1 % 60 == 0 )) || printf '%ds' $(( $1 % 60 ))
}

__done_notify() {    # $1 = exit status, $2 = seconds, $3 = command line
  (( __done_enabled && $2 >= DONE_MIN_SECONDS )) || return 0
  local line=${3#"${3%%[![:space:]]*}"}   # without leading whitespace
  [[ $line =~ $DONE_EXCLUDE ]] && return 0
  [[ $line =~ ^git(\ |$) && ! $line =~ ^git\ +(push|pull|fetch)(\ |$) ]] && return 0
  __done_focused && return 0

  local text title urgency=low
  text=$(__done_duration "$2")
  title="Done in $text"
  (( $1 )) && title="Failed ($1) after $text" urgency=critical
  # timeout: a stalled notification daemon can't hold the prompt for long
  timeout 1 notify-send --urgency="$urgency" --app-name=bash --icon=utilities-terminal \
    --hint=int:transient:1 --expire-time=3000 -- "$title" "${PWD/#"$HOME"/\~}/ $line" 2>/dev/null
}

# Desktop notifications only in a local graphical session
__done_enabled=0
if [[ -z $SSH_CONNECTION && ( $DISPLAY || $WAYLAND_DISPLAY ) ]] &&
   command -v notify-send >/dev/null; then
  __done_enabled=1
fi

# --- Timing: ble.sh hooks, or PS0 in plain Bash ---
__done_start='' __done_elapsed=0 __done_before='' __done_winfile=''

if [[ ${BLE_VERSION-} ]]; then
  # The command line comes from ble.sh, so space-prefixed commands can stay
  # out of history.
  HISTCONTROL=ignoreboth

  __done_preexec() {
    __done_start=$EPOCHSECONDS
    (( __done_enabled )) && __done_before=$(__done_window)
  }
  __done_postexec() {   # $1 = command line
    local status=$?
    [[ $__done_start ]] || return 0
    __done_elapsed=$(( EPOCHSECONDS - __done_start ))
    __done_start=''
    __done_notify "$status" "$__done_elapsed" "$1"
  }
  # `!='` registers the hook only when it is not present yet, so this survives
  # `source ~/.bashrc`: re-sourcing ble.sh empties its hook arrays and the
  # hooks are re-registered, without ever being duplicated.
  blehook PREEXEC!='__done_preexec'
  blehook POSTEXEC!='__done_postexec "$1"'
else
  # PS0 is expanded only after a command is submitted. The arithmetic sets the
  # start time in this shell; $(...) runs in a subshell, so it uses a file.
  __done_ps0='${PS1:0:$((__done_start=EPOCHSECONDS,0))}'
  if [[ $XDG_RUNTIME_DIR ]]; then
    __done_winfile=$XDG_RUNTIME_DIR/bash-done.$$
    if (( __done_enabled )); then
      __done_ps0+='$(__done_window >| "$__done_winfile")'
      __done_cleanup() {
        local status=$?
        rm -f -- "$__done_winfile"
        if [[ $__done_exit_trap ]]; then
          (exit "$status")
          eval "$__done_exit_trap"
        fi
        return "$status"
      }
      if [[ $(trap -p EXIT) != "trap -- '__done_cleanup' EXIT" ]]; then
        __done_exit_trap=$(trap -p EXIT)
        __done_exit_trap=${__done_exit_trap#trap -- }
        __done_exit_trap=${__done_exit_trap% EXIT}
        eval "__done_exit_trap=$__done_exit_trap"
        trap __done_cleanup EXIT
      fi
    fi
  fi
  [[ $PS0 == *__done_start* ]] || PS0+=$__done_ps0
  unset __done_ps0

  __done_end() {        # $1 = exit status; called from the prompt
    local cmd
    [[ $__done_start ]] || return 0
    __done_elapsed=$(( EPOCHSECONDS - __done_start ))
    __done_start=''
    __done_before=''
    [[ -r $__done_winfile ]] && __done_before=$(< "$__done_winfile")
    cmd=$(HISTTIMEFORMAT='' history 1)
    [[ $cmd =~ ^\ *[0-9]+\*?\ +(.*) ]] && cmd=${BASH_REMATCH[1]}
    __done_notify "$1" "$__done_elapsed" "$cmd"
  }
fi

# 6. Prompt: cwd, git branch, duration, user@host over SSH, >>
#
# Secure git prompt. Single quotes prevent double-evaluation of malicious branch names.
__git_segment=''
for __git_prompt in /usr/share/git/completion/git-prompt.sh \
                    /usr/lib/git-core/git-sh-prompt; do
  if [[ -r $__git_prompt ]]; then
    . "$__git_prompt"
    GIT_PS1_SHOWDIRTYSTATE=1
    GIT_PS1_SHOWSTASHSTATE=1
    GIT_PS1_SHOWUNTRACKEDFILES=1
    GIT_PS1_SHOWUPSTREAM=auto
    __git_segment='\[\e[90m\]$(__git_ps1 " (%s)")\[\e[0m\]'
    break
  fi
done
unset __git_prompt

# Re-enable this tmux's key handling when nested-over-SSH exits (see tmux.conf F12).
# Runs on every prompt but only acts while the client key-table is left "off".
__tmux_restore() {
  [[ $TMUX ]] || return 0
  [[ $(tmux display-message -p '#{client_key_table}' 2>/dev/null) == off ]] || return 0
  tmux set -u prefix \; set -u key-table \; set -u status-style \; refresh-client -S
}

__bash_prompt() {
  local status=$? dur='' color=35
  __tmux_restore

  # Plain Bash only; under ble.sh, POSTEXEC has already done this
  [[ ${BLE_VERSION-} ]] || __done_end "$status"

  (( __done_elapsed >= 5 )) && dur=" \[\e[33m\]$(__done_duration "$__done_elapsed")\[\e[0m\]"
  __done_elapsed=0

  history -a
  (( status )) && color=31

  PS1="\[\e[34m\]\w\[\e[0m\]$__git_segment$dur"
  [[ $SSH_CONNECTION ]] && PS1+=' \[\e[90m\]\u@\h\[\e[0m\]'
  PS1+="\n\[\e[${color}m\]>>\[\e[0m\] "

  return "$status"
}

# Prepend to ensure $? is captured before any other PROMPT_COMMAND runs
[[ ${PROMPT_COMMAND[*]} == *__bash_prompt* ]] ||
  PROMPT_COMMAND="__bash_prompt${PROMPT_COMMAND:+;$PROMPT_COMMAND}"

# 7. Greeting & Final Attach
if [[ -z $SSH_CONNECTION ]] && command -v fastfetch >/dev/null; then
  __fastfetch_stamp=${XDG_RUNTIME_DIR:-/tmp}/fastfetch-${UID}-${XDG_SESSION_ID:-session}
  if (set -o noclobber; > "$__fastfetch_stamp") 2>/dev/null; then
    fastfetch
  fi
  unset __fastfetch_stamp
fi
[[ ${BLE_VERSION-} ]] && ble-attach
