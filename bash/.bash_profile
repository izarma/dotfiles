#
# ~/.bash_profile
#

[[ -f ~/.bashrc ]] && . ~/.bashrc

if [[ $- == *i* && -n ${SSH_CONNECTION-} && -z ${TMUX-} && -z ${NO_TMUX-} ]] &&
   command -v tmux >/dev/null 2>&1; then
  tmux new-session -A -s main && exit
  echo "tmux failed (exit $?), falling back to a plain shell" >&2
fi
