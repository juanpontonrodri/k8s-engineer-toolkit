# 🚀 My Kubernetes Toolkit

> A personal guide to the tools, CLIs, and aliases I use daily as a Kubernetes engineer.

---

## 📋 Table of Contents

- [Core CLI](#-core-cli)
- [Local Development Environments](#-local-development-environments)
- [Graphical Interfaces & TUI](#-graphical-interfaces--tui)
- [Productivity Tools (Shell)](#-productivity-tools-shell)
- [Shell: Oh My Zsh & Plugins](#-shell-oh-my-zsh--plugins)
- [Plugin Aliases (Quick Reference)](#-plugin-aliases-quick-reference)
- [Custom Aliases & Workflows (aliases.zsh)](#-custom-aliases--workflows-aliaseszsh)
- [Deep Dive: stern](#-deep-dive-stern)
- [Deep Dive: Powerlevel10k](#-deep-dive-powerlevel10k)
- [Deep Dive: Navi](#-deep-dive-navi)
- [Deep Dive: kubecm](#-deep-dive-kubecm)
- [Local Virtualization: Multipass](#-local-virtualization-multipass)
- [Technology Monitoring](#-technology-monitoring)
- [📦 Installation & Setup](#-installation--setup)
- [🔧 Completions (Autocompletion)](#-completions-autocompletion)
- [📝 Notes](#-notes)

---

## ⚙️ Core CLI

| Tool | Version | Installation | Description |
|---|---|---|---|
| **[kubectl](https://github.com/kubernetes/kubectl)** | v1.35.3 | `brew` | The official Kubernetes CLI. Used to interact with the API Server to manage resources (pods, deployments, services, etc.). The indispensable Swiss Army knife. |
| **[kubecolor](https://github.com/kubecolor/kubecolor)** | — | `brew` | A kubectl wrapper that colorizes the output of any command. Highlights pods by status (Running=green, CrashLoopBackOff=red), diffs in rollouts, and makes the output much more readable. My aliases point to `kubecolor` instead of `kubectl` directly. |
| **[kubespy](https://github.com/huazhihao/kubespy)** | — | `brew` | A real-time resource observer. Shows changes to a Kubernetes resource second by second (status, conditions, events). Very useful for understanding deployment lifecycles, monitoring rollouts, or debugging pod startup issues. |
| **[kubert](https://github.com/idebeijer/kubert)** | 0.5.0 | `brew` | **Our tool of choice** for fast context and namespace management with interactive `fzf` selection. This is what we use in our environment instead of `kubectx`/`kubens`. |
| **[kubecm](https://github.com/sunny0826/kubecm)** | — | `brew` | The ultimate tool for managing `kubeconfig` files. Allows merging multiple configs, cleaning up orphan entries, and renaming contexts. Useful for operating with kubeconfigs and can substitute `kubectx` or `kubens` for context/namespace management. |
| **[kubectx / kubens](https://github.com/ahmetb/kubectx)** | — | `brew` | Classic alternative for switching between contexts (`kubectx`) and namespaces (`kubens`). *Note: We prefer `kubert`.* |
| **[kubie](https://github.com/kubie-org/kubie)** | — | `brew` | Another powerful alternative for managing contexts and namespaces. Offers shell isolation, allowing different contexts to be open in different terminals without interference. |

---

## 🧪 Local Development Environments

| Tool | Version | Installation | Description |
|---|---|---|---|
| **[kind](https://github.com/kubernetes-sigs/kind)** | 0.31.0 | `brew` | **K**ubernetes **IN** **D**ocker. Creates ephemeral Kubernetes clusters using Docker containers as nodes. Ideal for CI/CD tests, local development, and testing multi-node configurations. |
| **[minikube](https://github.com/kubernetes/minikube)** | v1.38.1 | `brew` | Creates a local single-node (or multi-node) Kubernetes cluster. Supports multiple drivers (Docker, VirtualBox, KVM). Very useful for development and learning with integrated addons (dashboard, metrics-server, etc.). |

---

## 🖥️ Graphical Interfaces & TUI

| Tool | Type | Installation | Description |
|---|---|---|---|
| **[k9s](https://github.com/derailed/k9s)** | TUI (terminal) | `brew` | A full terminal dashboard to navigate clusters, view pods, logs, events, YAML, and more with keyboard shortcuts. Very fast and requires no browser. Ideal as a visual complement to kubectl aliases. |
| **[Freelens](https://github.com/freelensapp/freelens)** | GUI (desktop) | AppImage / `.deb` | Open-source fork of Lens. A complete graphical IDE for Kubernetes: resource explorer, logs, shell, metrics, multi-cluster support. Useful for a panoramic view of the cluster or for visual demos. |
| **[Headlamp](https://headlamp.dev/)** | GUI (web) | Helm / standalone | Lightweight and extensible web dashboard for Kubernetes. Can be deployed within the cluster or run as a desktop app. Clean and modern interface with plugin support. |

---

## 🛠️ Productivity Tools (Shell)

Tools that enhance the general terminal workflow and complement Kubernetes management.

| Tool | Installation | Description |
|---|---|---|
| **[fzf](https://github.com/junegunn/fzf)** | `brew` | General-purpose fuzzy finder. Interactively filters any list (files, history, processes, k8s contexts...). The backbone of many fast workflows. |
| **[bat](https://github.com/sharkdp/bat)** | `brew` | A modern `cat` replacement with syntax highlighting, line numbers, and Git integration. Perfect for reading Kubernetes manifest YAMLs. |
| **[eza](https://github.com/eza-community/eza)** | `brew` | A modern `ls` replacement with icons, colors, and directory tree support. Makes filesystem navigation much more visual. |
| **[ripgrep (rg)](https://github.com/BurntSushi/ripgrep)** | `brew` | Extremely fast text search tool (alternative to `grep`). Respects `.gitignore` and is up to 10x faster than traditional `grep`. Indispensable for searching manifest repos. |
| **[fd](https://github.com/sharkdp/fd)** | `brew` | A modern alternative to `find`. Faster, with simpler syntax, and respects `.gitignore`. Useful for quickly locating configuration files. |
| **[zoxide](https://github.com/ajeetdsouza/zoxide)** | `brew` | A smart `cd` replacement that learns your most visited directories. Jump to any directory using fragments of its name (e.g., `z k8s` → `/home/user/projects/k8s-cluster`). |
| **[atuin](https://github.com/atuinsh/atuin)** | `brew` | A shell history replacement with full-text search, sync across machines, and stats. Never lose a long `kubectl` command again. |
| **[navi](https://github.com/denisidoro/navi)** | `brew` | Interactive cheatsheet in the terminal. Save and search command snippets with fillable variables. Ideal for complex `kubectl` commands you don't recall 100%. |
| **[stern](https://github.com/stern/stern)** | `brew` | Multi-pod and multi-container log tailing with colors. Filter by name, namespace, or label. The best way to follow logs from an entire deployment in real-time. |
| **[gh](https://github.com/cli/cli)** | `brew` | The official GitHub CLI. Manage PRs, issues, releases, and Actions workflows without leaving the terminal. |
| **[git-extras](https://github.com/tj/git-extras)** | `brew` | A collection of extra Git commands (`git summary`, `git effort`, `git changelog`...). Adds useful shortcuts to the Git workflow. |
| **[rtk](https://github.com/rtk-ai/rtk)** | `brew` | A toolkit for reducing LLM token consumption and managing development workflows. |

---

## 🧩 Shell: Oh My Zsh & Plugins

My shell is built upon [Oh My Zsh](https://github.com/ohmyzsh/ohmyzsh) with the **[Powerlevel10k](https://github.com/romkatv/powerlevel10k)** theme and **14 plugins** providing autocompletion, aliases, and extra features.

### Base Configuration

```bash
# ~/.zshrc
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"

plugins=(
    git                     # Git aliases (~150 aliases)
    docker                  # Docker aliases (~40 aliases)
    kubectl                 # kubectl aliases (~160 aliases)
    kubectx                 # Autocompletion for kubectx/kubens
    helm                    # Helm autocompletion/helpers
    fzf                     # fzf integration with Zsh (Ctrl+T, Ctrl+R, Alt+C)
    nvm                     # Auto-loading for Node Version Manager
    zsh-syntax-highlighting # Real-time syntax highlighting on the command line
    zsh-autosuggestions     # Command suggestions based on history (Fish-style)
    zsh-completions         # Extra collection of autocompletion definitions
    thefuck                 # Corrects the last erroneous command with 'fuck' or Esc-Esc (https://github.com/nvbn/thefuck)
    git-extras              # Autocompletion for git-extras commands
    colored-man-pages       # Colorized man pages for better readability
    dirhistory              # Navigate directory history with Alt+←/→/↑/↓
)
```

### Plugin Descriptions

#### 🔌 Plugins generating aliases

| Plugin | What it does | Generated Aliases | Typical Prefix |
|---|---|---|---|
| **[git](https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/git)** | The most powerful plugin. Generates ~150 aliases for the entire Git workflow. Also defines helper functions like `git_current_branch` and `git_main_branch`. | `g`, `ga`, `gc`, `gco`, `gd`, `gf`, `gl`, `gm`, `gp`, `gr`, `gst`, `gsw`... | `g*` |
| **[docker](https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/docker)** | Aliases for managing containers, images, networks, and Docker volumes. | `dps`, `dbl`, `drit`, `dlo`, `dxcit`, `dils`, `dnls`, `dvls`... | `d*` |
| **[kubectl](https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/kubectl)** | Generates ~160 aliases covering nearly the entire kubectl API: get, describe, edit, delete, logs, rollout, scale... | `kgp`, `kgd`, `kgno`, `kdp`, `kdd`, `ked`, `kdel`, `kl`, `kpf`, `ksd`... | `k*` |
| **[dirhistory](https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/dirhistory)** | Allows navigating through directory history using keyboard shortcuts. | `cde` (internal alias) | — |

#### 🔌 Functionality Plugins (no aliases)

| Plugin | What it provides |
|---|---|
| **[fzf](https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/fzf)** | Integrates fzf with Zsh: `Ctrl+T` (search files), `Ctrl+R` (fuzzy history), `Alt+C` (fuzzy cd). No aliases, but transforms terminal interaction. |
| **[kubectx](https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/kubectx)** | Adds Tab autocompletion for `kubectx` and `kubens`. No aliases generated. |
| **[helm](https://github.com/helm/helm)** | Adds completion support for `helm` commands used in Kubernetes workflows. |
| **[nvm](https://github.com/nvm-sh/nvm)** | Lazy-loads `nvm` (only when needed), speeding up shell startup. |
| **[zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting)** | Colorizes commands as you type: green = valid, red = not found. Detects errors before you press Enter. |
| **[zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions)** | Shows a gray suggestion from history as you type. Accept with `→` or `End`. Extremely powerful with long kubectl commands. |
| **[zsh-completions](https://github.com/zsh-users/zsh-completions)** | A bundle of +300 additional autocompletion definitions (docker-compose, pip, cargo, etc.). |
| **[thefuck](https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/thefuck)** | After an erroneous command, press `Esc Esc` (or type `fuck`) for it to suggest/execute the correction automatically. |
| **[git-extras](https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/git-extras)** | Autocompletion for `git-extras` commands (`git summary`, `git effort`, etc.). |
| **[colored-man-pages](https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/colored-man-pages)** | Applies colors to `man` pages to improve readability. No setup needed, it just works. |

---

## 📖 Plugin Aliases (Quick Reference)

> **Important**: this section covers aliases generated automatically by Oh My Zsh plugins (`git`, `docker`, `kubectl`, etc.).
> Those aliases are intentionally **not** defined in [`aliases.zsh`](./aliases.zsh).

### 🔹 `git` Plugin — Most Used

The Git plugin generates the most aliases. Here are the most useful ones by category:

#### Basic Operations

```bash
g          # git
gst        # git status
gss        # git status --short
gsb        # git status --short --branch
```

#### Staging & Commits

```bash
ga .       # git add .                        → Add all to staging
gaa        # git add --all                    → Add all (including deletions)
gc         # git commit --verbose             → Commit showing the diff
gc!        # git commit --verbose --amend     → Amend last commit
gcmsg "fix"# git commit --message "fix"       → Fast commit with inline message
gca        # git commit --verbose --all       → Add all + commit in one step
gcam "msg" # git commit --all --message "msg" → Fastest way: add + commit + message
```

#### Branches

```bash
gb         # git branch                       → List local branches
gba        # git branch --all                 → List local + remote branches
gbD feat   # git branch -D feat               → Force delete branch
gcb new    # git checkout -b new              → Create and switch to new branch
gcm        # git checkout $(git_main_branch)  → Auto-jump to main/master
gsw feat   # git switch feat                  → Switch to branch (modern)
gswc new   # git switch --create new          → Create and switch (modern)
```

#### Fetch, Pull & Push

```bash
gf         # git fetch
gfa        # git fetch --all --tags --prune --jobs=10  → Full fetch and cleanup
gl         # git pull
gpr        # git pull --rebase                → Pull with rebase (clean history)
gpra       # git pull --rebase --autostash    → Pull + rebase + auto-stash local changes
gp         # git push
gpf        # git push --force-with-lease      → Secure force push
gpsup      # git push --set-upstream origin $(git_current_branch) → First branch push
```

#### Diffs & Logs

```bash
gd         # git diff                         → Diff of unstaged changes
gds        # git diff --staged                → Diff of staged changes
glog       # git log --oneline --decorate --graph       → Compact log with graph
glola      # git log --graph --pretty="..." --all       → Visual log of ALL branches
glods      # git log --graph --pretty="..." --date=short → Log with short dates
```

#### Stash

```bash
gsta       # git stash push                   → Save changes temporarily
gstp       # git stash pop                    → Recover last stash
gstl       # git stash list                   → List stashes
gstd       # git stash drop                   → Delete last stash
```

#### Rebase & Merge

```bash
grbi       # git rebase --interactive         → Interactive rebase (squash, reorder...)
grbm       # git rebase $(git_main_branch)    → Rebase onto main
grba       # git rebase --abort               → Cancel rebase during conflict
gm         # git merge
gmff       # git merge --ff-only              → Merge only if fast-forward
gms        # git merge --squash               → Squash merge (single commit)
```

#### Full Workflow Example with Aliases

```bash
# Create feature branch from updated main
gcm && gpr                    # Go to main + pull with rebase
gcb feature/api-gateway       # Create new branch

# Work, commit
gaa && gcmsg "feat: add api gateway"  # Add all + commit with message

# Push branch and create PR
gpsup                         # Push + set upstream
gh pr create --fill            # Create PR via gh CLI

# After merge, cleanup
gcm && gpr                    # Back to main + pull
gbd feature/api-gateway       # Delete local branch
```

---

### 🔹 `docker` Plugin — Most Used

```bash
# Containers
dps        # docker ps                        → List active containers
dpsa       # docker ps -a                     → List all (including stopped)
drit       # docker container run -it         → Run an interactive container
dxcit      # docker container exec -it        → Interactive exec into active container
dlo        # docker container logs            → View container logs
dst        # docker container start           → Start stopped container
dstp       # docker container stop            → Stop container
drm        # docker container rm              → Remove container
drm!       # docker container rm -f           → Force remove container
dsta       # docker stop $(docker ps -q)      → Stop ALL active containers

# Images
dils       # docker image ls                  → List local images
dbl        # docker build                     → Build image
dipu       # docker image push                → Push to registry
dipru      # docker image prune -a            → Cleanup unused images

# Network & Volumes
dnls       # docker network ls                → List networks
dvls       # docker volume ls                 → List volumes

# Cleanup
dsprune    # docker system prune              → Full Docker system cleanup
```

#### Workflow Example with Aliases

```bash
dbl -t myapp:v1 .             # Build image
drit --rm -p 8080:80 myapp:v1 # Run and test interactively
dlo -f <container_id>         # Follow log stream
dsta                          # Stop everything when finished
dsprune                       # Full cleanup
```

---

### 🔹 `kubectl` Plugin — Most Used

The kubectl plugin generates **~160 aliases** with a consistent naming pattern:

| Prefix | Operation | Example |
|---|---|---|
| `kg*` | `kubectl get` | `kgp` = get pods, `kgd` = get deployments, `kgno` = get nodes |
| `kd*` | `kubectl describe` | `kdp` = describe pods, `kdd` = describe deployment |
| `ke*` | `kubectl edit` | `kep` = edit pod, `ked` = edit deployment |
| `kdel*` | `kubectl delete` | `kdelp` = delete pods, `kdeld` = delete deployment |
| `kl*` | `kubectl logs` | `kl` = logs, `klf` = logs -f, `kl1h` = logs --since 1h |
| `kr*` | `kubectl rollout` | `krrd` = rollout restart deploy, `krsd` = rollout status deploy |
| `ks*` | `kubectl scale` | `ksd` = scale deployment, `ksss` = scale statefulset |

#### Get — The Fundamentals

```bash
# Pods
kgp        # kubectl get pods                 → Pods in current namespace
kgpa       # kubectl get pods -A              → Pods in ALL namespaces
kgpwide    # kubectl get pods -o wide         → Pods with IP and node
kgpsl      # kubectl get pods --show-labels   → Pods with labels visible
kgpall     # kubectl get pods -A -o wide      → Full view: all pods, with IPs and nodes

# Other Common Resources
kgd        # kubectl get deployment           → Deployments
kgda       # kubectl get deployment -A        → Deployments in all namespaces
kgds       # kubectl get daemonset            → DaemonSets
kgss       # kubectl get statefulset          → StatefulSets
kgs        # kubectl get svc                  → Services
kgno       # kubectl get nodes                → Cluster nodes
kgns       # kubectl get namespaces           → Namespaces
kgi        # kubectl get ingress              → Ingresses
kgsec      # kubectl get secret               → Secrets
kgcm       # kubectl get configmaps           → ConfigMaps
kgpvc      # kubectl get pvc                  → PersistentVolumeClaims
kge        # kubectl get events --sort-by=".lastTimestamp"  → Sorted events

# Watch (Live Monitoring)
kgpw       # kubectl get pods --watch         → Pod watch
kgdw       # kubectl get deployment --watch   → Deployment watch
kgew       # kubectl get events ... --watch   → Event watch
```

#### Describe, Edit, Delete

```bash
# Describe (Inspect resources in detail)
kdp nginx  # kubectl describe pods nginx      → Full detail of a pod
kdd myapp  # kubectl describe deployment myapp
kdno node1 # kubectl describe node node1      → Detailed info of a node

# Edit (Edit resources live with $KUBE_EDITOR)
ked myapp  # kubectl edit deployment myapp    → Open deployment in vi
kecm cfg   # kubectl edit configmap cfg

# Delete
kdelp pod1 # kubectl delete pods pod1
kdeld myapp# kubectl delete deployment myapp
kdelf f.yml# kubectl delete -f f.yml          → Delete from file
```

#### Logs

```bash
kl pod1    # kubectl logs pod1                → Pod logs
klf pod1   # kubectl logs -f pod1             → Stream logs (follow)
kl1h pod1  # kubectl logs --since 1h pod1     → Logs from the last hour
klf1m pod1 # kubectl logs --since 1m -f pod1  → Stream last few minutes
```

#### Rollout & Scale

```bash
krrd myapp # kubectl rollout restart deployment myapp  → Graceful restart
krsd myapp # kubectl rollout status deployment myapp   → Watch rollout status
kru myapp  # kubectl rollout undo myapp                → Rollback to previous
ksd myapp --replicas=5  # kubectl scale deployment myapp → Manual scale
```

#### Apply & Config

```bash
kaf f.yml  # kubectl apply -f f.yml           → Apply a manifest
kapk dir/  # kubectl apply -k dir/            → Apply with Kustomize
keti pod1 -- bash  # kubectl exec -ti pod1 -- bash  → Open shell in pod
kpf svc/myapp 8080:80  # kubectl port-forward → Local port-forward

# Context & Config
kcuc ctx   # kubectl config use-context ctx   → Switch context
kcgc       # kubectl config get-contexts      → List contexts
kccc       # kubectl config current-context   → View current context
kcn ns     # kubectl config set-context --current --namespace ns → Switch namespace
```

#### Debugging Workflow Example with Aliases

```bash
# 1. Check general cluster health
kgno                          # Nodes Ready?
kgpa                          # Any pod in CrashLoopBackOff?
kge                           # Last events

# 2. Investigate a problematic pod
kgp -n production             # List pods in namespace
kdp nginx-7f8b5c -n production  # Full describe
klf nginx-7f8b5c -n production  # Stream logs

# 3. Exec for interactive debug
keti nginx-7f8b5c -n production -- sh

# 4. Resolve with a rolling restart
krrd nginx -n production      # Graceful restart
krsd nginx -n production      # Verify completion
```

---

### 🔹 `dirhistory` Plugin

Allows navigating through visited directory history with keyboard shortcuts:

| Shortcut | Action |
|---|---|
| `Alt + ←` | Go to previous directory (like "back" in a browser) |
| `Alt + →` | Go to next directory (if you went back earlier) |
| `Alt + ↑` | Move up to parent directory (`cd ..`) |
| `Alt + ↓` | Enter the first subdirectory |

---

### 🔹 Aliases generated by Oh My Zsh (core)

Besides plugins, Oh My Zsh generates some useful default aliases:

```bash
# Fast Directory Navigation
..         # cd ..
...        # cd ../..
....       # cd ../../..
.....      # cd ../../../..
-          # cd -                             → Back to previous directory
1          # cd -1                            → Go to directory #1 in history
2          # cd -2                            → Go to directory #2
# ... up to 9

# Listing
l          # ls -lah
la         # ls -lAh
ll         # ls -lh

# Utilities
_          # sudo                             → Quick prefix: _ apt update
md         # mkdir -p                         → Create directories recursively
rd         # rmdir
```

---

## ⌨️ Custom Aliases & Workflows (aliases.zsh)

This repository includes an [aliases.zsh](./aliases.zsh) file with useful custom wrappers (in addition to plugins). You can load it directly in your shell:

```bash
# Add to the end of your .zshrc
source path/to/k8s-management-tools/aliases.zsh
```

> **Scope**: `aliases.zsh` only contains custom wrappers/shortcuts maintained in this repo.
> Plugin-generated aliases are documented in the previous section.

### 🔹 Power Kubernetes

Custom Kubernetes wrappers are redirected to **kubecolor** to maintain colorized output and autocompletion support:

```bash
function k() { kubecolor "$@"; }               # Base wrapper
function kg() { kubecolor get "$@"; }          # Generic get (e.g., kg deploy -A)
function kgp() { kubecolor get pods "$@"; }    # Pods in current namespace
function kdp() { kubecolor describe pod "$@"; }# Quick pod describe
function kaf() { kubecolor apply -f "$@"; }    # Direct apply
function kgpo() { kubecolor get pods -o wide "$@"; } # Wide view (IP/NODE)
function kge() { kubecolor get events --sort-by=".lastTimestamp" "$@"; } # Ordered events
function kgpa() { kubecolor get pods -A "$@"; }# All namespaces
function kyml() { kubecolor get -o yaml "$@"; }# YAML output for any resource

alias kubectl='kubecolor'                      # Direct kubectl usage also uses kubecolor
alias kgpw='watch -d kubecolor get pods'       # Pod watch in current ns
alias kgpaw='watch -d kubecolor get pods -A'   # Multi-namespace pod watch with diff
alias kcx='kubert ctx'                         # Switch context with kubert (fzf interactive)
alias kns='kubert ns'                          # Switch namespace with kubert (fzf interactive)
alias ktop='watch kubecolor top pod -n default' # CPU/Mem usage monitor
```

> **Note**: The `aliases.zsh` file also includes `compdef` so these custom wrappers (`kgpo`, `kaf`, `kge`, etc.) maintain autocompletion just like `kubectl`.

### 🔹 Search & Navigation with fzf+bat

```bash
alias sp='fzf --preview "bat --color=always --style=numbers --line-range=:500 {}"'
# → Search files interactively with bat color preview

alias nsp='nano $(sp)'
# → Search with fzf+bat and open in Nano

alias ssp='subl $(sp)'
# → Search with fzf+bat and open in Sublime Text
```

### 🔹 Zsh Widgets (Keyboard Shortcuts)

Advanced functions bound to key combinations:

| Shortcut | Function | What it does |
|---|---|---|
| `Ctrl+W` | `zcd` | Opens zoxide + fzf: searches frequent directories and jumps to selection |
| `Ctrl+E` | `fzf_cd_here` | Lists subdirectories of current path with fzf and `cd`s to selection |
| `Ctrl+G` | `navi_widget` | Opens navi to search cheatsheets and insert command into prompt |
| `Ctrl+R` | fzf (plugin) | Fuzzy history search (also overwritten by atuin) |
| `Ctrl+T` | fzf (plugin) | Search files in current directory and insert path |
| `Alt+C` | fzf (plugin) | Search directories with fzf and `cd` directly |

```bash
# zcd implementation (in .zshrc)
function zcd() {
    local dir
    dir=$(zoxide query -l | fzf) && cd "$dir" && zle reset-prompt
}
zle -N zcd
bindkey '^w' zcd

# fzf_cd_here implementation
function fzf_cd_here() {
    local dest
    dest=$(find * .[^.]* -maxdepth 0 -type d | fzf)
    if [[ -n "$dest" ]]; then
        cd "$dest" && zle reset-prompt
    fi
}
zle -N fzf_cd_here
bindkey '^e' fzf_cd_here

# navi_widget implementation
function navi_widget() {
    LBUFFER=$(navi --print)
    zle reset-prompt
}
zle -N navi_widget
bindkey '^g' navi_widget
```

### 🔹 Powerful Defaults

Transparently replacing classic tools with modern alternatives:

```bash
alias ls='eza --icons'                    # ls with modern icons and colors
alias cat='bat --paging=never'            # cat with syntax highlighting
alias grep='rg'                           # Ultra-fast grep with ripgrep
```

---

## 🔬 Deep Dive: stern

[stern](https://github.com/stern/stern) is a tool for tailing logs from **multiple pods and containers simultaneously**, with color-coded pods. It's what `kubectl logs -f` should be: when a deployment has 5 replicas, `stern` shows logs from all 5 at once, each with a different color.

### Why stern instead of `kubectl logs`?

| `kubectl logs` | `stern` |
|---|---|
| One pod at a time | Multiple pods simultaneously |
| Requires exact pod name | Accepts regex, labels, selectors |
| No colors per pod | Different color for each pod/container |
| Doesn't survive pod restarts | Auto-reconnects if pods restart |
| Requires `-c` for multi-container | Shows all containers by default |

### Basic Usage

```bash
# Logs from all pods containing "nginx"
stern nginx

# Logs from an entire deployment
stern -l app=my-api

# Logs from a specific namespace
stern nginx -n production

# Logs from all pods in a namespace
stern . -n kube-system

# Only the "sidecar" container for pods matching "api"
stern api -c sidecar

# Logs from the last 5 minutes
stern nginx --since 5m

# Only logs containing "ERROR" or "WARN"
stern nginx | grep -E 'ERROR|WARN'
```

---

## 🎨 Deep Dive: Powerlevel10k

[Powerlevel10k](https://github.com/romkatv/powerlevel10k) is an extremely fast and configurable Zsh theme. Its strength for a Kubernetes engineer is showing the **active cluster context and namespace directly in the prompt**, preventing commands from being executed against the wrong cluster.

### Cluster Context in the Prompt

In `~/.p10k.zsh`, you can customize how the Kubernetes context is displayed:

```bash
# Show kubecontext + namespace
typeset -g POWERLEVEL9K_KUBECONTEXT_SHOW_ON_COMMAND='kubectl|kubens|kubectx|k9s|stern|kubert|kind|minikube|kubecm'

# Colors by environment (visual distinction between prod and dev)
typeset -g POWERLEVEL9K_KUBECONTEXT_PROD_CONTENT_EXPANSION='⎈ ${P9K_KUBECONTEXT_NAME} / ${P9K_KUBECONTEXT_NAMESPACE}'
typeset -g POWERLEVEL9K_KUBECONTEXT_PROD_FOREGROUND=1   # Red for production
```

---

## 🧭 Deep Dive: Navi

[Navi](https://github.com/denisidoro/navi) is an **interactive cheatsheet in the terminal**. You save commands with variables in `.cheat` files, then find them using fuzzy search.

### Workflow Example

```
1. You need to port-forward but forgot the exact syntax
2. Press Ctrl+G → navi opens
3. Type "port-forward" → fuzzy match shows the command
4. Select it → navi asks for the namespace (real list from kubectl)
5. Asks for the pod (real list from that namespace)
6. The full command is inserted into your terminal, ready for Enter
```

---

## 🧭 Deep Dive: kubecm

[KubeCM](https://github.com/sunny0826/kubecm) is the ultimate `kubeconfig` manager. While `kubectx` is limited to switching context, `kubecm` manages the full lifecycle of your configuration.

### Essential Commands

```bash
# Switch context (interactive)
kubecm switch

# Switch namespace (interactive)
kubecm ns

# Add a new kubeconfig to your current config
kubecm add -f new_cluster.yaml

# Cleanup dead or orphan entries
kubecm clear
```

---

## 🏗️ Local Virtualization: Multipass

[Multipass](https://github.com/canonical/multipass) is Canonical's tool for spinning up Ubuntu VMs instantly. On Linux, it uses KVM by default—perfect for testing clean installs, MicroK8s, or multi-VM setups.

---

## 📡 Technology Monitoring

How I stay up to date with the Kubernetes and Cloud Native ecosystem.

### RSS Reader: Miniflux

I use **[Miniflux](https://github.com/miniflux/v2)**, a self-hosted, minimalist, and fast solution deployed on my own infrastructure.

#### Key Feeds I Follow (Selection)

My feeds are organized by theme. You can find the **[full OPML file](feeds.opml)** in this repository. These are the main categories with highlighted examples:

- **☁️ Kubernetes & Cloud Native**: [Kubernetes Official Blog](https://kubernetes.io/blog/), [Last Week in Kubernetes Development (LWKD)](https://lwkd.info), [CNCF](https://www.cncf.io/).
- **🏗️ Cloud Platforms & Infrastructure**: AWS Architecture, Google Cloud Blog, Hashicorp, Cloudflare.
- **🛠️ DevOps, SRE & Observability**: [SRE Weekly](https://sreweekly.com), DevOps.com, Datadog.
- **⚙️ Engineering Blogs**: DoorDash, GitHub, Slack, Uber, Netflix, Stripe, Shopify.
- **📚 Architecture & Engineering Insights**: [The Pragmatic Engineer](https://blog.pragmaticengineer.com), [Julia Evans](https://jvns.ca), [Martin Kleppmann](https://martin.kleppmann.com), Dan Luu.
- **📰 Tech News & Analysis**: Hacker News, TechCrunch, The New Stack, Product Hunt, The Verge.
- **🚀 Startups & Product**: Y Combinator, First Round Review, Andrew Chen, Sam Altman.

### Monitoring Flow
My tech monitoring relies on passive discovery and active experimentation. I use RSS feeds, curated newsletters (Hacker News, KubeWeekly), and specialized networks. If a tool appears repeatedly, I put it through the "lab" using `kind` for a quick evaluation.

---

## 📦 Installation & Setup

Most tools are installed via [Homebrew](https://brew.sh/):

```bash
# Core Kubernetes
brew install kubectl kubecolor kubespy kind minikube stern k9s kubie

# kubert (via tap)
brew install idebeijer/tap/kubert --cask

# Productivity
brew install fzf bat eza ripgrep fd zoxide atuin navi gh git-extras
```

---

## 🔧 Completions (Autocompletion)

To ensure autocompletion works correctly, it's best to load it dynamically in your `~/.zshrc`. This ensures completions stay updated with your tool versions.

Add these lines to your `~/.zshrc` (preferably before initializing Oh My Zsh or calling `compinit`):

```bash
# Kubernetes & Core Tools
source <(kubectl completion zsh)
source <(kubecolor completion zsh)
source <(kind completion zsh)
source <(minikube completion zsh)
source <(stern completion zsh)
source <(gh completion -s zsh)

# Productivity Tools
source <(fzf --zsh)
source <(zoxide init zsh)
source <(atuin init zsh)
```

---

## 📝 Notes

- `kubert` and `kubie` are excellent alternatives to `kubectx`/`kubens`; we prioritize `kubert` in this environment.
- Keyboard shortcuts (`Ctrl+W`, `Ctrl+E`, `Ctrl+G`) require configuring Zsh widgets in your `.zshrc`.
- Third-party plugins like `zsh-syntax-highlighting` must be cloned into `$ZSH_CUSTOM/plugins/`.

---

> **Last Updated:** April 2026
