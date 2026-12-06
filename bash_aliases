####################Aliases####################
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
alias work="cd /media/panda/D/work"
alias pingir='/home/panda/scripts/network-split-tunnel/network-split-tunnel.sh test'
alias pip=pip3
alias python=python3

newalias() {
  "${EDITOR:-nano}" "$HOME/.bash_aliases"
  # shellcheck disable=SC1090
  source "$HOME/.bashrc"
  "$HOME/scripts/dotfiles/push-aliases.sh"
}

cd() {
    builtin cd "$@" && ls
}
locate() {
    sudo updatedb && command locate "$@"
}
####################Aliases####################
# keep-a-copy-test
