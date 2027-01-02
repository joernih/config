# Init
alias nva="nvim -u $HOME/InitJIH/config/nvim/vim/init.vim"
alias nvb="nvim -u $HOME/InitJIH/config/nvim/sim/init.lua"
alias nvv="nvim $HOME/InitJIH/README.md -u $HOME/InitJIH/config/nvim/vim/init.vim"
alias nvl="nvim $HOME/InitJIH/README.md -u $HOME/InitJIH/config/nvim/init.lua"
alias nvm="nvim $HOME/InitJIH/README.md -u $HOME/InitJIH/config/hypr/monitors.conf"
#alias nvc="nvim $HOME/HomepageJIH/_quarto.yml"
alias a='cd ~'
#alias c='clear'
alias d='& disown'
alias e='exit'
alias h='history'
alias r='ranger'
alias s='source'
alias t='tmux'
alias v='nvim'
# Quarto
alias qr='quarto render . & disown'
alias qp='quarto preview . & disown'
alias qpi='quarto preview --profile intn . & disown'
alias qpe='quarto preview --profile extn . & disown'
alias qpa='quarto preview --profile artc . & disown'
alias qpb='quarto preview --profile book. & disown'
alias qpw='quarto preview --profile html . & disown'
# Other
# ## General
alias okindle='brave https://read.amazon.com & disown'
# Remote access
alias cmob='nmcli d wifi connect Abc password oledole321'        # Mobil
alias cbol='nmcli d wifi connect Get-4A9A53 password ednmwyyazy' # Harbitzalleen
alias cedu='nmcli d wifi connect eduroam'                        # Mobil
alias cal='cal -y -w -m'
alias nomachine='/usr/NX/bin/nxplayer & disown'         #for the program itself
alias nomachines='/usr/NX/bin/nxclient -admin & disown' #– for the “service” monitor
# Change shell
alias chsb='chsh -s /bin/bash'
alias chsz='chsh -s /bin/zsh'
alias gcch='git config --local credential.helper "cache --timeout=36000"'
# LAN
alias lscan='sudo arp-scan --localnet'
alias gsmp='git push origin HEAD:main'
alias ipi='ip route get 1 | awk "{print \$7}"'
alias ipe='curl -4 icanhazip.com'
alias isoa='sudo dd bs=4M if=$HOME/Isos/manjaro-kde-24.0.7-240821-linux69.iso of=/dev/sda conv=fdatasync status=progress'
alias isom='sudo dd bs=4M if=$HOME/Isos/manjaro-kde-24.0.7-240821-linux69.iso of=/dev/sda conv=fdatasync status=progress'
# Tesing
alias lsd="ls -l | awk '{print \$6, \$7, \$8, \$9, \$10}'"
alias sgo="signal-desktop password-flag='kwallet6' & disown"
alias mnp="cd $HOME/Mnt"
alias zeg="zen-browser https://docs.google.com/spreadsheets/d/1Gdf8xlaoCjAzDZ7h_vtGOib4fVx_aS_JMJnbRwLCsxg/edit?gid=0#gid=0"
alias zer="zen-browser file:///home/joernih/Sensur/AFA231/"
alias zea="zen-browser https://hiof.instructure.com/courses/9390/assignments/44301"
alias zeb="zen-browser https://docs.google.com/spreadsheets/d/14lMrVRDj_jZsPfkqQq7--mW_GXLNSobOe6ACT7Gb6Qg/edit"
alias p="python3"
alias wgkg="cd $HOME/.ssh; wg genkey | tee privatekey | wg pubkey > publickey"
#alias zeg1='zen-browser "https://docs.google.com/spreadsheets/d/1Gdf8xlaoCjAzDZ7h_vtGOib4fVx_aS_JMJnbRwLCsxg/edit?pli=1&gid=1993795176#gid=1993795176" "file:///home/joernih/Sensur/SFB10816/SFB30820%201%20Finansteori.pdf" "file:///home/joernih/Sensur/SFB10816/Eksamen_SFB30820_Finansteori_2025_V_K_losn.pdf"'
alias pacu='sudo pacman -S --noconfirm --needed --noconfirm - < ~/InitJIH/packages/pckfull.txt 2>/dev/null'
alias yayu='yay         -S --noconfirm --needed --noconfirm - < ~/InitJIH/packages/yayfull.txt 2>/dev/null'
alias pacu='sudo pacman -Syu --noconfirm; yay -Syu --noconfirm'
alias hypr='Hyprland'
alias plwy='startplasma-wayland'
alias plx1='startplasma-x11'
alias qtwy='qtile'
alias qtx1='qtile'
# hyprctl keyword monitor DP-4,preferred,auto,1,transform,1
alias rhyc='libreoffice /home/joernih/Research/Hyperinflation/inst/script/genr_mod.csv & disown'

alias tnse="tmux new-session -t abc"
alias tase="tmux attach-session -t abc"
alias trse="tmux restore-session -t abc"

# Omarchy
# Produksjon
alias pnvm="cp -r $HOME/.config/nvim $HOME/InitJIH/config"
alias poma="cp -r $HOME/.config/omarchy $HOME/InitJIH/omarchy"
alias phyp="cp -r $HOME/.config/hypr $HOME/InitJIH/hypr"
alias omon="nvim $HOME/.config/hypr/monitors.lua"
# #alias tase="tmux attach-session -t abc"
# # alias omhy= "cp -r $HOME/.config/hypr $HOME/InitJIH/config/test"
# # Devlopmen
# #alias omon="nvim $HOME/InitJIH/README.md"
#
alias aicoi="ssh joernihai@192.168.0.31"
alias aicox="ssh joernihai@84.211.254.61"
#alias tmses="tmux new-session -d -s Admin \; new-session -d -s Forsk \; new-session -d -s Kursp \; new-session -d -s Egen"
#alias tmses="tmux new-session -d -s Termn \;new-session -d -s Admin \; new-session -d -s Forsk \; new-session -d -s Kursp \; new-session -d -s Egen"
