# ~/.profile: executed by the command interpreter for login shells.
# This file is not read by bash(1), if ~/.bash_profile or ~/.bash_login
# exists.
# see /usr/share/doc/bash/examples/startup-files for examples.
# the files are located in the bash-doc package.

# the default umask is set in /etc/profile; for setting the umask
# for ssh logins, install and configure the libpam-umask package.
#umask 022

# if running bash
if [ -n "$BASH_VERSION" ]; then
    # include .bashrc if it exists
    if [ -f "$HOME/.bashrc" ]; then
	. "$HOME/.bashrc"
    fi
fi

# set PATH so it includes user's private bin if it exists
if [ -d "$HOME/bin" ] ; then
    PATH="$HOME/bin:$PATH"
fi

# set PATH so it includes user's private bin if it exists
if [ -d "$HOME/.local/bin" ] ; then
    PATH="$HOME/.local/bin:$PATH"
fi

# 自动读取 Windows 主机 IP 并设置代理
echo "=== 开始执行 .profile ==="
if [ -f /mnt/d/wsl_setup/wsltmp/winip.txt ]; then
	win_ip=$(cat /mnt/d/wsl_setup/wsltmp/winip.txt | tr -d '\r' | tr -d ' ')
	export http_proxy="http://$win_ip:7890"
	export https_proxy="http://$win_ip:7890"
	export all_proxy="socks5://$win_ip:7890"
    echo "WSL代理已自动设置为 $win_ip:7890"
else
    echo "未找到主机IP文件，未设置代理"
fi
echo "=== .profile 执行完成 ==="