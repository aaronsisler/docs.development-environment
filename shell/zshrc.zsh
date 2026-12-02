# =============================================================================
# Shell options
# =============================================================================

# Treat "# ..." as a comment at the prompt too, so pasted commands with comments work
setopt interactivecomments

# =============================================================================
# Tools and applications
# =============================================================================

# IntelliJ: open a folder or file, e.g. `idea .`
# (a function, because aliases can't take arguments)
function idea() {
  open -na "IntelliJ IDEA.app" --args "$@"
}

# =============================================================================
# Navigation
# =============================================================================

alias cdbruno="cd ~/Business/docs/api-client"
alias cddocs="cd ~/Business/docs/development-environment"
alias cdservice="cd ~/Business/applications/who-am-i/service"

# =============================================================================
# Containers
# =============================================================================

# Podman machine (the Linux VM containers run in)

# True if the default Podman machine is running (used by the functions below)
function _pm_running() {
  [ "$(podman machine inspect --format '{{.State}}' 2>/dev/null)" = "running" ]
}

function pmstart() {
  if _pm_running; then
    echo "Podman is already running"
  else
    podman machine start
  fi
}

function pmstop() {
  if _pm_running; then
    podman machine stop
  else
    echo "Podman is already stopped"
  fi
}

# Status: running containers if the machine is up, a short message if not
function pms() {
  if _pm_running; then
    echo "Podman is running"
    echo
    podman ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"
  else
    echo "Podman is not running (start it with pmstart)"
  fi
}

# Podman compose files
alias pmlocalup="podman compose -f ./compose.local.yaml up -d --build"
alias pmlocaldown="podman compose -f ./compose.local.yaml down"
alias pmup="podman compose -f ./compose.yaml up -d --build"
alias pmdown="podman compose -f ./compose.yaml down"

# =============================================================================
# Databases and cloud
# =============================================================================

# Needs psql: `brew install libpq` (see the PostgreSQL doc)
alias dbinit="psql -d postgres -f init.sql"

# AWS against LocalStack
alias awslocal="aws --profile=local --endpoint-url http://localhost:4566"
alias awslocalddb="aws --profile=local --endpoint-url http://localhost:4566 dynamodb"
alias awslocals3="aws --profile=local --endpoint-url http://localhost:4566 s3"

# =============================================================================
# Shell configuration
# =============================================================================

alias openrc="open -e ~/.zshrc"
alias sourcerc="exec zsh"

# =============================================================================
# Homebrew
# =============================================================================

# --greedy also upgrades self-updating casks (IntelliJ, DBeaver) that brew skips by default
alias brewup="brew upgrade --greedy"
alias brewl="brew list"

# =============================================================================
# Maven
# =============================================================================

alias mvnc='mvn clean'
alias mvncgs='mvn clean generate-sources'
alias mvnci='mvn clean install'
alias mvncist='mvn clean install -DskipTests=true'
alias mvncis='mvn clean install sonar:sonar'
alias mvnsa='mvn spotless:apply'
alias mvnv='mvn verify'

# =============================================================================
# Git
# =============================================================================

alias gita='git add .'
alias gitb='git branch'
alias gitba='git branch -a'
alias gitc='git commit -m'
alias gitcss='git commit -m "Safety save"'
alias gitcb='git checkout -b'
alias gitcm='git checkout main'
alias gitco='git checkout'
alias gitdb='git branch -D'
# Deletes every local branch except main (and the one you're on, which git won't delete)
alias gitdblocal='git branch --format="%(refname:short)" | grep -vx "main" | xargs git branch -D'
alias gitfo='git fetch origin'
alias gitfop='git fetch origin --prune'
alias gitp='git push origin "$(git branch --show-current)"'
alias gitpm='git pull origin main'
alias gitpo='git pull origin "$(git branch --show-current)"'
alias gitreset='git reset --hard'
alias gits='git status'

# =============================================================================
# Version managers and PATH
# =============================================================================

# Python: Homebrew's current Python as plain `python` and `pip`
export PATH="$(brew --prefix)/opt/python/libexec/bin:$PATH"

# Node.js versions via fnm; switches automatically in folders with .nvmrc or .node-version
command -v fnm >/dev/null && eval "$(fnm env --use-on-cd --shell zsh)"

# =============================================================================
# Completions and prompt
# =============================================================================

# Completions installed by Homebrew (git, podman, fnm and others)
fpath=("$(brew --prefix)/share/zsh/site-functions" $fpath)
# Turns on zsh's tab completion
autoload -Uz compinit
compinit

eval "$(starship init zsh)"

# =============================================================================
# THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
# =============================================================================

export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"