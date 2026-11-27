#
# ~/.bash_profile
#

rm -f -- "${XDG_RUNTIME_DIR:-/tmp}/fastfetch-${UID}-${XDG_SESSION_ID:-session}"

[[ -f ~/.bashrc ]] && . ~/.bashrc
