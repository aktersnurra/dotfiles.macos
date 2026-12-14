alias ll='ls -lah'
alias la='ls -A'
alias l='ls -CF'
alias cp='cp -iv'
alias mv='mv -iv'
alias rm='rm -viI'
alias mkdir='mkdir -pv'
alias grep='grep --color=auto'
alias diff='diff --color=auto'
alias e='${EDITOR:-nvim}'
alias v='${EDITOR:-nvim}'
alias zsource='source "${ZDOTDIR:-$HOME/.config/zsh}/.zshrc"'
alias gst='git status'
alias gl='git log'
alias gcl='git clone'

# Kubernetes
alias k='kubectl'
alias kgp='kubectl get pods'
alias kgpn='kubectl get pods -n'
alias kgpa='kubectl get pods -A'
alias kgd='kubectl get deployments'
alias kgs='kubectl get svc'
alias kgn='kubectl get nodes'
alias kgsec='kubectl get secrets'
alias kdsec='kubectl describe secret'
alias kesec='kubectl edit secret'
alias kgcm='kubectl get configmaps'
alias kdcm='kubectl describe configmap'
alias kecm='kubectl edit configmap'
alias kdp='kubectl describe pod'
alias kl='kubectl logs'
alias klf='kubectl logs -f'
alias ke='kubectl exec -it'

if command -v kubectl >/dev/null 2>&1 && (( $+functions[compdef] )); then
  source <(kubectl completion zsh)
  compdef k=kubectl
fi
