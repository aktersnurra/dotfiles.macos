export HOMEBREW_NO_ANALYTICS=1

# Prefer blue (#BAD7FF in no-clown-fiesta) over green for executables and valid commands
export CLICOLOR=1
export LSCOLORS="exgxfxdxexegedabagacad"
export LS_COLORS="di=34:ln=36:ex=34:so=35:pi=33:bd=33:cd=33"

typeset -gA ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[command]='fg=blue'
ZSH_HIGHLIGHT_STYLES[builtin]='fg=blue'
ZSH_HIGHLIGHT_STYLES[alias]='fg=blue'
ZSH_HIGHLIGHT_STYLES[function]='fg=blue'
ZSH_HIGHLIGHT_STYLES[hashed-command]='fg=blue'
ZSH_HIGHLIGHT_STYLES[precommand]='fg=blue,underline'
