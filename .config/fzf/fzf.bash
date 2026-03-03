# Setup fzf
# ---------
if [[ ! "$PATH" == *${XDG_DATA_HOME:-$HOME/.local/share}/fzf/bin* ]]; then
  PATH="${PATH:+${PATH}:}${XDG_DATA_HOME:-$HOME/.local/share}/fzf/bin"
fi

eval "$(fzf --bash)"
