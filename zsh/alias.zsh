# ~/.config/zsh/aliases.zsh - Custom Aliases

# Modern CLI tool aliases
alias ls='eza --color=always --group-directories-first'
alias ll='eza -alF --color=always --group-directories-first'
alias la='eza -a --color=always --group-directories-first'
alias l='eza -F --color=always --group-directories-first'
alias lt='eza -aT --color=always --group-directories-first' # tree listing
alias l.='eza -a | egrep "^\."'

# bat (better cat)
alias cat='bat --style=auto'
alias catt='bat --style=plain' # cat without styling

# Modern alternatives
alias find='fd'
alias grep='rg'
alias du='ncdu'
alias top='btm'  # bottom
alias ps='procs' 2>/dev/null || 'ps'

# Navigation with zoxide
alias cd='z'
alias cdi='zi' # interactive cd

# Git aliases (enhanced)
alias g='git'
alias ga='git add'
alias gaa='git add .'
alias gc='git commit'
alias gcm='git commit -m'
alias gca='git commit -am'
alias gp='git push'
alias gpl='git pull'
alias gs='git status'
alias gd='git diff'
alias gdt='git difftool'
alias gb='git branch'
alias gco='git checkout'
alias gcb='git checkout -b'
alias gl='git log --oneline --graph --decorate'
alias gla='git log --oneline --graph --decorate --all'
alias gst='git stash'
alias gstp='git stash pop'
alias gf='git fetch'
alias lg='lazygit'

# Development aliases
# Python
alias py='python3'
alias pip='pip3'
alias venv='python3 -m venv'
alias activate='source venv/bin/activate'
alias serve='python3 -m http.server'

# UV (Python package manager)
alias uvr='uv run'
alias uvi='uv init'
alias uva='uv add'
alias uvs='uv sync'
alias uvsh='uv shell'
alias uvl='uv lock'

# Node.js
alias ni='npm install'
alias nid='npm install --save-dev'
alias nig='npm install --global'
alias nr='npm run'
alias ns='npm start'
alias nt='npm test'
alias nb='npm run build'
alias nln='npm run lint'

# Yarn
alias yi='yarn install'
alias ya='yarn add'
alias yad='yarn add --dev'
alias yr='yarn run'
alias ys='yarn start'
alias yt='yarn test'
alias yb='yarn build'

# pnpm
alias pi='pnpm install'
alias pa='pnpm add'
alias pad='pnpm add --save-dev'
alias pr='pnpm run'
alias ps='pnpm start'
alias pt='pnpm test'
alias pb='pnpm build'

# Rust
alias cb='cargo build'
alias cr='cargo run'
alias ct='cargo test'
alias cc='cargo check'
alias cu='cargo update'
alias cn='cargo new'
alias cw='cargo watch'
alias cf='cargo fmt'
alias ccl='cargo clippy'

# Go
alias gb='go build'
alias gr='go run'
alias gt='go test'
alias gm='go mod'
alias gmt='go mod tidy'
alias gmi='go mod init'

# Directory navigation
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'
alias ~='cd ~'
alias -- -='cd -'

# Safety aliases
alias rm='rm -i'
alias cp='cp -i'
alias mv='mv -i'

# System information
alias df='df -h'
alias du='du -h'
alias free='free -h'
alias top='htop'
alias ports='netstat -tulanp'

# Package management
alias install='sudo apt install'
alias update='sudo apt update && sudo apt upgrade'
alias search='apt search'
alias show='apt show'
alias autoremove='sudo apt autoremove'
alias autoclean='sudo apt autoclean'

# Git aliases
alias g='git'
alias ga='git add'
alias gaa='git add .'
alias gc='git commit'
alias gcm='git commit -m'
alias gca='git commit -am'
alias gp='git push'
alias gpl='git pull'
alias gs='git status'
alias gd='git diff'
alias gb='git branch'
alias gco='git checkout'
alias gcb='git checkout -b'
alias gl='git log --oneline --graph --decorate'
alias gla='git log --oneline --graph --decorate --all'
alias gst='git stash'
alias gstp='git stash pop'
alias gf='git fetch'

# Python aliases
alias py='python3'
alias pip='pip3'
alias venv='python3 -m venv'
alias activate='source venv/bin/activate'

# UV (Python package manager) aliases
alias uvr='uv run'
alias uvi='uv init'
alias uva='uv add'
alias uvs='uv sync'
alias uvsh='uv shell'

# Rust aliases
alias cb='cargo build'
alias cr='cargo run'
alias ct='cargo test'
alias cc='cargo check'
alias cu='cargo update'
alias cn='cargo new'

# Development aliases
alias serve='python3 -m http.server'
alias json='python3 -m json.tool'
alias urlencode='python3 -c "import sys, urllib.parse; print(urllib.parse.quote_plus(sys.argv[1]))"'
alias urldecode='python3 -c "import sys, urllib.parse; print(urllib.parse.unquote_plus(sys.argv[1]))"'

# System monitoring
alias psg='ps aux | grep'
alias listening='lsof -i -P -n | grep LISTEN'
alias meminfo='cat /proc/meminfo'
alias cpuinfo='cat /proc/cpuinfo'

# Network
alias ping='ping -c 5'
alias wget='wget -c'
alias ipa='ip addr show'
alias publicip='curl -s ifconfig.me'
alias localip='ip route get 1.1.1.1 | awk "{print \$7}"'

# File operations
alias mkdir='mkdir -pv'
alias mount='mount | column -t'
alias path='echo -e ${PATH//:/\\n}'
alias now='date +"%T"'
alias nowdate='date +"%d-%m-%Y"'

# Archives
alias tarc='tar -czf'
alias tarx='tar -xzf'
alias tart='tar -tzf'

# Neofetch and anifetch aliases
alias nf='neofetch'
alias anif='anifetch'
alias sysinfo='anifetch example.mp4 -r 15 -W 35 -H 18 -ff 2>/dev/null || neofetch'
alias animatedfetch='anifetch_random'

# Quick edit configs
alias zshconfig='$EDITOR ~/.zshrc'
alias starshipconfig='$EDITOR ~/.config/starship.toml'
alias aliasconfig='$EDITOR ~/.config/zsh/aliases.zsh'
alias gitconfig='$EDITOR ~/.gitconfig'
alias neoconfig='$EDITOR ~/.config/neofetch/config.conf'

# Useful functions as aliases
alias weather='curl wttr.in'
alias cheat='curl cht.sh'
alias qr='qrencode -t ansiutf8'

# Docker aliases (if Docker is installed)
if command -v docker &> /dev/null; then
    alias d='docker'
    alias dc='docker-compose'
    alias dps='docker ps'
    alias dpsa='docker ps -a'
    alias di='docker images'
    alias drm='docker rm'
    alias drmi='docker rmi'
    alias dstop='docker stop'
    alias dstart='docker start'
    alias drestart='docker restart'
    alias dlog='docker logs'
    alias dexec='docker exec -it'
    alias dprune='docker system prune -f'
fi

# Tmux aliases (if tmux is installed)
if command -v tmux &> /dev/null; then
    alias ta='tmux attach'
    alias tls='tmux list-sessions'
    alias tnew='tmux new-session'
fi

# Find largest files
alias findbig='find . -type f -exec ls -la {} \; | sort -rn -k5 | head -10'

# Reload shell
alias reload='source ~/.zshrc && echo "ZSH config reloaded!"'

# Quick directory listing
alias tree='tree -C'
alias treea='tree -Ca'
alias tree1='tree -C -L 1'
alias tree2='tree -C -L 2'
alias tree3='tree -C -L 3'

# System cleanup
alias cleanup='sudo apt autoremove && sudo apt autoclean'

# Quick file search
alias ff='find . -name'
alias ffi='find . -iname'

# Process management
alias killall='killall -v'
alias pskill='sudo pkill -f'

# Text processing
alias wc='wc -l'
alias sort='sort -n'
alias uniq='uniq -c'

# Development server shortcuts
alias server8000='python3 -m http.server 8000'
alias server3000='python3 -m http.server 3000'

# Chmod shortcuts
alias mx='chmod +x'
alias 000='chmod 000'