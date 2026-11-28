#
# ~/.bash_profile
#

[[ -f ~/.bashrc ]] && . ~/.bashrc

if [[ $- == *i* && -n ${SSH_CONNECTION-} && -z ${TMUX-} && -z ${NO_TMUX-} ]] &&
   command -v tmux >/dev/null 2>&1 && command -v tmux-main >/dev/null 2>&1; then
  tmux-main && exit
  echo "tmux failed (exit $?), falling back to a plain shell" >&2
fi
