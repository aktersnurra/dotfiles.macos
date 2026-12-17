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
alias oc='opencode'
alias zsource='source "${ZDOTDIR:-$HOME/.config/zsh}/.zshrc"'
alias gst='git status'
alias gl='git log'
alias gcl='git clone'

# Kubernetes
alias k='kubectl'
alias kgp='kubectl get pods -n'
alias kgd='kubectl get deployments -n'
alias kgs='kubectl get svc -n'
alias kgn='kubectl get nodes'
alias kgsec='kubectl get secrets -n'
alias kdsec='kubectl describe secret -n'
alias kesec='kubectl edit secret -n'
alias kgcm='kubectl get configmaps -n'
alias kdcm='kubectl describe configmap -n'
alias kecm='kubectl edit configmap -n'
alias kdp='kubectl describe pod -n'
alias kl='kubectl logs -n'
alias klf='kubectl logs -f -n'
alias ke='kubectl exec -it -n'
alias kpf='kubectl port-forward -n'

if command -v kubectl >/dev/null 2>&1 && (( $+functions[compdef] )); then
  source <(kubectl completion zsh)
  compdef k=kubectl
fi
