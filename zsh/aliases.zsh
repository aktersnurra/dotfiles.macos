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

kubectl() {
  if [[ -z "${HTTPS_PROXY:-}${https_proxy:-}" ]] && /usr/bin/nc -z 127.0.0.1 9000 2>/dev/null; then
    HTTPS_PROXY=http://127.0.0.1:9000 command kubectl "$@"
  else
    command kubectl "$@"
  fi
}

if command -v kubectl >/dev/null 2>&1 && (( $+functions[compdef] )); then
  _kubectl_run_with_timeout() {
    local proxy_env=()
    if [[ -z "${HTTPS_PROXY:-}${https_proxy:-}" ]] && /usr/bin/nc -z 127.0.0.1 9000 2>/dev/null; then
      proxy_env=(HTTPS_PROXY=http://127.0.0.1:9000)
    fi
    env "${proxy_env[@]}" /usr/bin/perl -e '
      my $pid = fork();
      if ($pid == 0) { exec @ARGV; exit 127 }
      $SIG{ALRM} = sub { kill 9, $pid; waitpid($pid, 0); exit 124 };
      alarm 4;
      waitpid($pid, 0);
      alarm 0;
      exit($? >> 8);
    ' -- "$@"
  }
  source <(command kubectl completion zsh | command sed 's|out=$(eval ${requestComp} 2>/dev/null)|out=$(_kubectl_run_with_timeout /bin/zsh -fc "${requestComp}" 2>/dev/null)|')
  compdef k=kubectl
fi
