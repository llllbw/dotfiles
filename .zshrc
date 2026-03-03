# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi
# 自动读取 Windows 主机 IP 并设置代理
if [ -f /mnt/d/wsl_setup/wsltmp/winip.txt ]; then
	win_ip=$(cat /mnt/d/wsl_setup/wsltmp/winip.txt | tr -d '\r' | tr -d ' ')
	export http_proxy="http://$win_ip:7890"
	export https_proxy="http://$win_ip:7890"
	export all_proxy="socks5://$win_ip:7890"
    echo "WSL代理已自动设置为 $win_ip:7890"
else
    echo "未找到主机IP文件，未设置代理"
fi

# Created by newuser for 5.9
HISTFILE="$HOME/.local/state/zsh/history"
HISTSIZE=1000
SAVEHIST=1000

alias ls='ls --color=auto'

source ${XDG_DATA_HOME:-$HOME/.local/share}/zsh/plugins/zsh-completions/zsh-completions.plugin.zsh

autoload -Uz compinit && compinit
zstyle ':completion:*' menu select

[ -f ${XDG_CONFIG_HOME:-$HOME/.config}/fzf/fzf.zsh ] && source ${XDG_CONFIG_HOME:-$HOME/.config}/fzf/fzf.zsh
export FZF_DEFAULT_OPTS="--height 40% --border --info=inline"

source ${XDG_DATA_HOME:-$HOME/.local/share}/zsh/plugins/fzf-tab/fzf-tab.plugin.zsh
zstyle ':fzf-tab:*' fzf-flags ${(z)FZF_DEFAULT_OPTS}

export PATH="$HOME/.local/bin:$PATH"
eval "$(zoxide init zsh)"
export _ZO_FZF_OPTS="--height 40% --border --inline-info"

function zoxide_fzf() {
  local dir
  dir=$(zoxide query -l | fzf --height 40% --border --inline-info) && cd "$dir"
}
zle -N zoxide_fzf
bindkey '^[z' zoxide_fzf   # Alt+Z


source ${XDG_DATA_HOME:-$HOME/.local/share}/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source ${XDG_DATA_HOME:-$HOME/.local/share}/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

source ${XDG_DATA_HOME:-$HOME/.local/share}/zsh/plugins/powerlevel10k/powerlevel10k.zsh-theme
# To customize prompt, run p10k configure or edit ${XDG_CONFIG_HOME:-$HOME/.config}/zsh/p10k.zsh.
[[ ! -f ${XDG_CONFIG_HOME:-$HOME/.config}/zsh/p10k.zsh ]] || source ${XDG_CONFIG_HOME:-$HOME/.config}/zsh/p10k.zsh

PYTHONHISTFILE="$HOME/.local/state/python/history"
LESSHISTFILE="$HOME/.local/state/less/history"
