#
# ~/.bash_profile
#

[[ -f ~/.bashrc ]] && . ~/.bashrc

if [[ $- == *i* && -z ${SSH_CONNECTION-} ]] && command -v fastfetch >/dev/null; then
  fastfetch
fi

if [[ $- == *i* && -n ${SSH_CONNECTION-} && -z ${TMUX-} ]] &&
   command -v tmux >/dev/null 2>&1; then
  exec tmux new-session -A -s main
fi
