# ============================================
# Minimal Zsh Config
# ============================================

# History
HISTSIZE=10000
SAVEHIST=10000
HISTFILE=~/.zsh_history
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS

# Completion
autoload -Uz compinit && compinit

# Starship prompt
eval "$(starship init zsh)"

# Aliases
alias vim="nvim"
alias v="nvim"
alias ls="ls -G"
alias ll="ls -lah"
alias ..="cd .."
alias ...="cd ../.."

# FZF
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
export FZF_DEFAULT_COMMAND='rg --files --hidden --follow --glob "!.git/*"'

# Claude Code API Key
# Get your key from: https://console.anthropic.com/settings/keys
# Uncomment and add your key after installation:
# export ANTHROPIC_API_KEY='sk-ant-...'
