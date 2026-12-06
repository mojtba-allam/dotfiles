####################Aliases####################
# Drop stale aliases so functions/this alias can load in an old terminal.
unalias newalias cd locate 2>/dev/null || true

alias freebuff="cd /home/panda/Downloads/squashfs-root ; ./AppRun"
alias cls="clear"
alias qaz="curl wttr.in/Qazvin?format=3"
alias ..="cd .." #go back
alias city="curl -s https://ipinfo.io/json | jq '.country, .city'"
alias open="xdg-open ."
alias myip="curl https://ipinfo.io/json"
alias ping="ping 8.8.8.8"
alias up='sudo apt update ; sudo apt upgrade -y ; sudo apt autoremove ; sudo apt autoclean ; read -p "Press Enter to clear..." && clear'
alias off="systemctl poweroff -i"
alias root="sudo -i"
alias unroot="exit"
alias sortdownload="~/scripts/organize_downloads.sh"
alias scanfiles="ncdu"
alias worktime="~/scripts/pc-usage-stats.sh"
alias workt="cd /media/panda/D/work"
alias pingir='/home/panda/scripts/network-split-tunnel/network-split-tunnel.sh test'
alias pip=pip3
alias python=python3
alias newalias='${EDITOR:-nano} ~/.bash_aliases && source ~/.bashrc && ~/scripts/dotfiles/push-aliases.sh'

cd() {
    builtin cd "$@" && ls
}
locate() {
    sudo updatedb && command locate "$@"
}
####################Aliases####################
