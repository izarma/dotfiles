#
# ~/.bash_profile
#

rm -f -- "${XDG_RUNTIME_DIR:-/tmp}/fastfetch-${UID}-${XDG_SESSION_ID:-session}"

[[ -f ~/.bashrc ]] && . ~/.bashrc

if [[ $- == *i* && -n ${SSH_CONNECTION-} && -z ${TMUX-} ]] &&
   command -v tmux >/dev/null 2>&1; then
  exec tmux new-session -A -s main
fi
