# =====================
# General Utility
# =====================

alias clr='clear'

# ls already defined in .bashrc with --color=auto
alias ll='ls -lh'
alias la='ls -lha'


# =====================
# Git
# =====================

alias g='git'
alias gs='git status'
alias ga='git add .'
alias gc='git commit -m'
alias gp='git push -u origin'


# =====================
# Python
# =====================

alias pym='python manage.py'
alias py3='python3'
alias pipi='pip install'

vv() {  # Activate venv
  source "$1/bin/activate"
}

mkvenv() {
  python3 -m venv "$1" && source "$1/bin/activate"
}


# =====================
# Docker
# =====================

alias d='docker'

# Support both docker-compose and docker compose
if command -v docker-compose >/dev/null 2>&1; then
  alias dc='docker-compose'
  alias dcl='docker-compose logs -f'
  alias dcp='docker-compose --profile'
  alias dce='docker-compose exec'
  alias dcr='docker-compose restart'
else
  alias dc='docker compose'
  alias dcl='docker compose logs -f'
  alias dcp='docker compose --profile'
  alias dce='docker compose exec'
  alias dcr='docker compose restart'
fi


# =====================
# System Info
# =====================

if command -v vm_stat >/dev/null 2>&1; then
  alias meminfo='top -l 1 | head -n 20'
  alias free='vm_stat'
else
  alias meminfo='free -h'
fi


# =====================
# Network Utility
# =====================

alias ports='sudo lsof -i -P -n | grep LISTEN'
alias myip='curl -s ifconfig.me'

killport() {
  sudo kill -9 "$(lsof -ti tcp:$1)" 2>/dev/null
}
