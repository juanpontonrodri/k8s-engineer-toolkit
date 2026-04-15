# 🚀 Custom Aliases & Workflows for Kubernetes
# This file contains a collection of aliases and functions to optimize your workflow.
# You can add this to your .zshrc with: source ~/path/to/aliases.zsh


# --- Power Defaults ---
alias ls='eza --icons'                    # Modern ls with icons
alias cat='bat --paging=never'            # cat with syntax highlighting
alias grep='rg'                           # Ultra-fast search (ripgrep)

# --- Kubernetes (Kubectl + Kubecolor) ---
# Custom wrappers: maintain color with kubecolor and accept extra arguments.
function k() { kubecolor "$@"; }                               # Base kubecolor wrapper
function kg() { kubecolor get "$@"; }                          # Generic get (e.g., kg deploy -A)
function kgp() { kubecolor get pods "$@"; }                    # Pods in current namespace
function kdp() { kubecolor describe pod "$@"; }                # Quick pod describe
function kaf() { kubecolor apply -f "$@"; }                    # Apply manifests
function kgpo() { kubecolor get pods -o wide "$@"; }           # Pods with IP/NODE/STATUS
function kge() { kubecolor get events --sort-by=".lastTimestamp" "$@"; } # Ordered events
function kgpa() { kubecolor get pods -A "$@"; }                # Pods in all namespaces
function kyml() { kubecolor get -o yaml "$@"; }                # YAML output for any resource
alias kubectl='kubecolor'                                      # Direct compatibility
alias kgpw='watch -d kubecolor get pods'
alias kgpaw='watch -d kubecolor get pods -A'
alias ktop='watch kubecolor top pod -n default'

# Completion for custom Kubernetes wrappers
if command -v kubectl >/dev/null 2>&1; then
  source <(kubectl completion zsh)
fi

if (( $+functions[_kubectl] )); then
  compdef _kubectl kubecolor k

  function _kg() {
    local -a _orig_words
    local _orig_current
    _orig_words=("${(@)words}")
    _orig_current=$CURRENT
    words=(kubectl get "${(@)words[2,-1]}")
    (( CURRENT += 1 ))
    _kubectl "$@"
    words=("${(@)_orig_words}")
    CURRENT=$_orig_current
  }

  function _kgp() {
    local -a _orig_words
    local _orig_current
    _orig_words=("${(@)words}")
    _orig_current=$CURRENT
    words=(kubectl get pods "${(@)words[2,-1]}")
    (( CURRENT += 2 ))
    _kubectl "$@"
    words=("${(@)_orig_words}")
    CURRENT=$_orig_current
  }

  function _kdp() {
    local -a _orig_words
    local _orig_current
    _orig_words=("${(@)words}")
    _orig_current=$CURRENT
    words=(kubectl describe pod "${(@)words[2,-1]}")
    (( CURRENT += 2 ))
    _kubectl "$@"
    words=("${(@)_orig_words}")
    CURRENT=$_orig_current
  }

  function _kaf() {
    local -a _orig_words
    local _orig_current
    _orig_words=("${(@)words}")
    _orig_current=$CURRENT
    words=(kubectl apply -f "${(@)words[2,-1]}")
    (( CURRENT += 2 ))
    _kubectl "$@"
    words=("${(@)_orig_words}")
    CURRENT=$_orig_current
  }

  function _kge() {
    local -a _orig_words
    local _orig_current
    _orig_words=("${(@)words}")
    _orig_current=$CURRENT
    words=(kubectl get events --sort-by=.lastTimestamp "${(@)words[2,-1]}")
    (( CURRENT += 3 ))
    _kubectl "$@"
    words=("${(@)_orig_words}")
    CURRENT=$_orig_current
  }

  function _kgpa() {
    local -a _orig_words
    local _orig_current
    _orig_words=("${(@)words}")
    _orig_current=$CURRENT
    words=(kubectl get pods -A "${(@)words[2,-1]}")
    (( CURRENT += 3 ))
    _kubectl "$@"
    words=("${(@)_orig_words}")
    CURRENT=$_orig_current
  }

  function _kgpo() {
    local -a _orig_words
    local _orig_current
    _orig_words=("${(@)words}")
    _orig_current=$CURRENT
    words=(kubectl get pods -o wide "${(@)words[2,-1]}")
    (( CURRENT += 4 ))
    _kubectl "$@"
    words=("${(@)_orig_words}")
    CURRENT=$_orig_current
  }

  function _kyml() {
    local -a _orig_words
    local _orig_current
    _orig_words=("${(@)words}")
    _orig_current=$CURRENT
    words=(kubectl get -o yaml "${(@)words[2,-1]}")
    (( CURRENT += 3 ))
    _kubectl "$@"
    words=("${(@)_orig_words}")
    CURRENT=$_orig_current
  }

  compdef _kubectl k
  compdef _kg kg
  compdef _kgp kgp
  compdef _kdp kdp
  compdef _kaf kaf
  compdef _kge kge
  compdef _kgpa kgpa
  compdef _kgpo kgpo
  compdef _kyml kyml
fi

# --- Context and Namespace Management ---
alias kcx='kubert ctx'                    # Interactive context switching (kubert)
alias kns='kubert ns'                     # Interactive namespace switching (kubert)

# --- Logs with Stern ---
alias sl='stern -l'                       # stern by label
alias sn='stern -n'                       # stern by namespace
alias sla='stern . -A'                    # logs from all namespaces

# --- Search and Navigation (fzf + bat) ---
alias sp='fzf --preview "bat --color=always --style=numbers --line-range=:500 {}"'
alias nsp='nano $(sp)'                    # Search and open with nano
alias ssp='subl $(sp)'                    # Search and open with sublime

# --- Widgets & Advanced Functions ---

# Search frequent directories with zoxide + fzf
function zcd() {
    local dir
    dir=$(zoxide query -l | fzf) && cd "$dir" && zle reset-prompt
}
zle -N zcd
bindkey '^w' zcd

# Explore subdirectories with fzf
function fzf_cd_here() {
    local dest
    dest=$(find * .[^.]* -maxdepth 0 -type d | fzf)
    if [[ -n "$dest" ]]; then
        cd "$dest" && zle reset-prompt
    fi
}
zle -N fzf_cd_here
bindkey '^e' fzf_cd_here

# Launch navi widget
function navi_widget() {
    LBUFFER=$(navi --print)
    zle reset-prompt
}
zle -N navi_widget
bindkey '^g' navi_widget
