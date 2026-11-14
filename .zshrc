
# ==================================================
# ZSH — TOKYO NIGHT CONFIGURATION
# Ubuntu 26.04 | Alacritty | Tmux
# ==================================================


# ==================================================
# 1. OH MY ZSH
# ==================================================

# Путь к установке Oh My Zsh
export ZSH="$HOME/.oh-my-zsh"

# Не загружать стандартную тему — используем собственный prompt
ZSH_THEME=""

# Подключаем Git-плагин Oh My Zsh
plugins=(git)

# Загружаем Oh My Zsh
source "$ZSH/oh-my-zsh.sh"


# ==================================================
# 2. ПЕРЕМЕННЫЕ ОКРУЖЕНИЯ
# ==================================================

# Локальные исполняемые файлы
export PATH="$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH"

# Предпочитаемый текстовый редактор
export EDITOR="nano"
export VISUAL="nano"

# Локализация терминала
# export LANG=en_US.UTF-8


# ==================================================
# 3. ИСТОРИЯ КОМАНД
# ==================================================

export HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000

# Не сохранять повторяющиеся команды подряд
setopt HIST_IGNORE_DUPS

# Общая история между открытыми терминалами
setopt SHARE_HISTORY

# Удалять лишние пробелы в истории
setopt HIST_REDUCE_BLANKS

# Автоматически сохранять историю
setopt INC_APPEND_HISTORY

# Переход в папку без команды cd
setopt AUTO_CD

# Разрешить комментарии в интерактивной оболочке
setopt INTERACTIVE_COMMENTS


# ==================================================
# 4. АВТОДОПОЛНЕНИЕ
# ==================================================

autoload -Uz compinit
compinit

# Игнорировать регистр при поиске дополнений
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'

# Красивый список вариантов дополнения
zstyle ':completion:*' menu select


# ==================================================
# 5. АВТОПОДСКАЗКИ И ПОДСВЕТКА СИНТАКСИСА
# ==================================================

# Подсказки команд из истории
source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh

# Подсветка синтаксиса
# Важно: этот модуль загружается последним среди Zsh-плагинов
source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh


# ==================================================
# 6. NVM — NODE VERSION MANAGER
# ==================================================

export NVM_DIR="$HOME/.nvm"

# Загрузка NVM
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

# Дополнения NVM
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"


# ==================================================
# 7. ДОПОЛНИТЕЛЬНОЕ ОКРУЖЕНИЕ
# ==================================================

# Переменные локальной среды
[ -s "$HOME/.local/bin/env" ] && . "$HOME/.local/bin/env"


# ==================================================
# 8. DOCKER — АЛИАСЫ
# ==================================================

alias d='docker'
alias dc='docker compose'

# Контейнеры
alias dps='docker ps'
alias dpsa='docker ps -a'

# Образы
alias di='docker images'

# Docker Compose
alias dcu='docker compose up -d'
alias dcd='docker compose down'
alias dcr='docker compose restart'
alias dcl='docker compose logs -f'
alias dcb='docker compose build'
alias dcp='docker compose pull'

# Очистка Docker
alias dclean='docker system prune'

# Остановить все запущенные контейнеры
alias dstopall='docker stop $(docker ps -q)'

# Быстрый доступ к сервисам Docker Compose
alias dphp='docker compose exec php'
alias dnginx='docker compose exec nginx'
alias dmysql='docker compose exec mysql'
alias dredis='docker compose exec redis'


# ==================================================
# 9. GIT — АЛИАСЫ
# ==================================================

alias g='git'
alias gs='git status -sb'
alias ga='git add'
alias gaa='git add --all'
alias gc='git commit'
alias gcm='git commit -m'
alias gp='git push'
alias gpl='git pull'
alias gd='git diff'
alias gds='git diff --staged'
alias gl='git log --oneline --graph --decorate -15'
alias gco='git checkout'
alias gsw='git switch'
alias gb='git branch'
alias gba='git branch -a'
alias gst='git stash'
alias gstp='git stash pop'


# ==================================================
# 10. UBUNTU — СИСТЕМНЫЕ АЛИАСЫ
# ==================================================

alias update='sudo apt update && sudo apt upgrade -y'
alias install='sudo apt install'
alias remove='sudo apt remove'
alias autoremove='sudo apt autoremove -y'
alias search='apt search'

# Состояние системы
alias ports='ss -tulpn'
alias mem='free -h'
alias disk='df -h'
alias cpu='top'
alias myip='hostname -I'


# ==================================================
# 11. ФАЙЛЫ И ПАПКИ
# ==================================================

alias ls='ls --color=auto'
alias ll='ls -lah --color=auto'
alias la='ls -A'

# Быстрый переход по каталогам
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

# Очистка терминала
alias c='clear'
alias cls='clear'

# Размеры файлов и свободное место
alias dus='du -sh * 2>/dev/null'
alias dfh='df -h'


# ==================================================
# 12. TMUX
# ==================================================

alias t='tmux'
alias ta='tmux attach'
alias tl='tmux list-sessions'
alias tn='tmux new-session'


# ==================================================
# 13. ДОПОЛНИТЕЛЬНЫЕ ФУНКЦИИ
# ==================================================

# Показать все расширения файлов в каталоге
ext() {
    find "${1:-.}" -type f | sed 's/.*\.//' | sort -u
}

# Создать папку и сразу перейти в неё
mkcd() {
    mkdir -p "$1" && cd "$1"
}

# Копировать вывод команды в буфер обмена X11
alias teec='tee >(xclip -selection clipboard)'


# ==================================================
# 14. FZF — TOKYO NIGHT
# ==================================================

export FZF_DEFAULT_OPTS='
--height=40%
--layout=reverse
--border=rounded
--info=inline
--prompt=" Search ❯ "
--pointer="▶"
--marker="✓"
--color=fg:#c0caf5,bg:#1a1b26,hl:#7aa2f7
--color=fg+:#c0caf5,bg+:#24283b,hl+:#7dcfff
--color=info:#bb9af7,prompt:#7aa2f7,pointer:#bb9af7
--color=marker:#9ece6a,spinner:#bb9af7,header:#565f89,border:#414868
'

# Горячие клавиши FZF
source <(fzf --zsh)


# ==================================================
# 15. БЫСТРЫЙ ПОИСК ПАПОК
# ==================================================

# Поиск проектов в ~/Projects
cproj() {
    local dir
    dir=$(find "$HOME/Projects" -mindepth 1 -maxdepth 2 -type d 2>/dev/null |
        fzf --prompt=' Projects ❯ ')
    [[ -n "$dir" ]] && cd "$dir"
}

# Поиск каталогов в домашней директории
cdir() {
    local dir
    dir=$(find "$HOME" -maxdepth 3 -type d 2>/dev/null \
        -not -path '*/.*' |
        fzf --prompt=' Directories ❯ ')
    [[ -n "$dir" ]] && cd "$dir"
}


# ==================================================
# 16. PROMPT — TOKYO NIGHT
# ==================================================

PROMPT='%F{#7aa2f7}%n@%m%f %F{#bb9af7}%~%f %(?.%F{#9ece6a}.%F{#f7768e})❯%f '

