#
# ~/.bash_profile
#

[[ -f ~/.bashrc ]] && . ~/.bashrc

if [[ $- == *i* && -z ${TMUX-} ]] &&
   command -v tmux >/dev/null 2>&1 && command -v tmux-main >/dev/null 2>&1; then
  if [[ -n ${SSH_CONNECTION-} ]] ||
     [[ $EUID -ne 0 && -z ${SUDO_USER-} && $(tty 2>/dev/null) == /dev/tty[0-9]* ]]; then
    tmux-main && exit
    echo "tmux failed (exit $?), falling back to a plain shell" >&2
  fi
fi
