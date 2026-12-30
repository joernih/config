#!/bin/bash

function sshc {
    local name=${1:-"joernih"}
    local ip=${2:-"31"}
    local port=${3:-"22"}
    ssh ${name}@192.168.0.${ip} -p ${port}
    #ssh joernih@192.168.0.8
}

#git fetch upstream && git reset --hard upstream/main
gpt() {
  local arg1="${1:-Say: testing}"
  local arg2=$(( ${2:-500} ))
  python3 "$HOME/homepageJIH/initsetup/AI/askai.py" "$arg1" "$arg2"
}

gitp() {
  git add --all
  git commit -m "$1"
  git push
}

gitpa() {
  git add --all
  git commit -m "$1"
  git push --recurse-submodules=on-demand
}

gitf() {
  git fetch upstream
  git merge upstream/main
  #git reset upstream/main
  # git reset --hard upstream/main
  # git fetch upstream && git reset --hard upstream/main
}

prcr() {
  gh pr create --fill
}

prli() {
  gh pr list
}

prre() {
  gh pr review "$1" --approve
}

prme() {
  gh pr merge "$1" --squash
}

#  - gh pr checkout 21 && git fetch origin main && git merge origin/main

#  - gh pr list
#  - gh pr close # --comment "Duplicate of #18"
#  - gh pr checkout 21 && git fetch origin main && git merge origin/main
#  - gh pr review # --approve 
#  - gh pr merge # --squash
#  - gh pr merge # --squash --auto

function j() {
	cd $(autojump $1)
}
function gf {
	google $1 & disown
}
function Rss {
  R -e "httpuv::runStaticServer(
    dir = .,
    port = 9090,
    browse = FALSE,
    headers = list(Access-Control-Allow-Origin =  '*')
  )"
}
function sgpt {
echo "$1" | chatgpt
}
tm() {
    git checkout $(git log --pretty=format:"%h%x09%an%x09%ad%x09%s" | fzf | cut -c 1-8)
}
function a {
echo "$1" | chatgpt
}

function gitpp() {
	git add --all
	git commit -m "$1"
	git push origin HEAD:main
}

function fins(){
  find . -name "$1"
}

function wins(){ 
  grep -r "$1" .
}


function sshk(){
  local name=${1:-"joernih"}
  local ip=${2:-"192.168.0.31"}
  ssh-keygen -t rsa -b 4096
  ssh-copy-id joernih@192.168.0.31
  ssh joernih@192.168.0.31
}

function blke(){
  #F9:9F:A7:53:0C:15
  #F9:9F:A7:43:0C:FC
  #34:88:5D:70:52:FB
  #D5:88:E3:D0:B9:77
  #[bluetooth]# [NEW] Device D5:88:E3:D5:B9:77 Exibel BT Keyboard
  MAC="D5:88:E3:D5:B9:77"  # Replace with your keyboard's MAC address
  bluetoothctl trust $MAC
  bluetoothctl disconnect $MAC
  until bluetoothctl connect $MAC; do
      echo "Try again"
      sleep 6
  done
}
#  alias tnse="tmux new-session -t abc"
#  alias tase="tmux attach-session -t abc"
# Create new tmux session (or attach if exists)
# tnse() {
#   local session="${1:-abc}"
#   tmux new-session -s "$session" || tmux attach-session -t "$session"
# }
# 
# # Attach to existing tmux session
# tase() {
#   local session="${1:-abc}"
#   if tmux has-session -t "$session" 2>/dev/null; then
#     tmux attach-session -t "$session"
#   else
#     echo "No session '$session' found."
#     return 1
#   fi
# }
#

tmses() {
  # Init
  if ! tmux has-session -t '=Init' 2>/dev/null; then
    tmux new-session -d -s Init -n Abc \
      'nvim /home/joernih/InitJIH/README.md'
  fi

  # Admin
  if ! tmux has-session -t '=Admin' 2>/dev/null; then
    tmux new-session -d -s Admin -n Homepage \
      'nvim /home/joernih/HomepageJIH/_quarto.yml'
  fi

  # Forsk
  if ! tmux has-session -t '=Forsk' 2>/dev/null; then
    tmux new-session -d -s Forsk -n Pandmakro \
      'nvim /home/joernih/Research/Pandmakro/_quarto.yml'

    tmux new-window -d -t '=Forsk:' -n Bachelor \
      'nvim /home/joernih/Intweb/Bacheloroppgaven/_quarto.yml'

    tmux new-window -d -t '=Forsk:' -n Covid-egen \
      'nvim /home/joernih/Research/Covid19/_quarto.yml'

    tmux new-window -d -t '=Forsk:' -n Covid-fhi \
      'nvim /home/joernih/Research/FHIC19VaccMort/README.md'
  fi

  # Kursp
  if ! tmux has-session -t '=Kursp' 2>/dev/null; then
    tmux new-session -d -s Kursp -n Finansteori \
      'nvim /home/joernih/Teaching/SFB30820Finansteori/_quarto.yml'

    tmux new-window -d -t '=Kursp:' -n Programmering \
      'nvim /home/joernih/Teaching/OEKA201ProgrammingWebPage/_quarto.yml'

    tmux new-window -d -t '=Kursp:' -n Mikro \
      'nvim /home/joernih/Teaching/SFB10816Mikrooekonomi/_quarto.yml'

    tmux new-window -d -t '=Kursp:' -n Makro \
      'nvim /home/joernih/Teaching/SFB10916Makrooekonomi/_quarto.yml'

    tmux new-window -d -t '=Kursp:' -n ReproducibleResearchAI \
      'nvim /home/joernih/Teaching/ReproducibleResearchAI/_quarto.yml'

    tmux new-window -d -t '=Kursp:' -n InternationalFinance \
      'nvim /home/joernih/Teaching/SFB12614InternationalFinance/README.md'
  fi

  # Egen
  if ! tmux has-session -t '=Egen' 2>/dev/null; then
    tmux new-session -d -s Egen -n Musikk \
      'nvim /home/joernih/Intweb/Musikk/_quarto.yml'
  fi
}

tmsai() {
  # Forsk
  if ! tmux has-session -t '=Forsk' 2>/dev/null; then

    tmux new-session -d -s Forsk -n Pandmakro \
      'nvim /home/joernih/Teaching/AgentTA/Pandmakro'

    tmux new-window -d -t '=Forsk:' -n Bachelor \
      'nvim /home/joernih/Intweb/Bacheloroppgaven/_quarto.yml'

  fi

}

