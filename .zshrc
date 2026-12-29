# Initialize Devbox Global Environment
eval "$(devbox global shellenv --init-hook)"

# Prompt
eval "$(starship init zsh)"

# History
export HISTSIZE=100000
export SAVEHIST=100000
export HISTFILE=~/.zsh_history
# Share history between sessions
setopt SHARE_HISTORY
setopt INC_APPEND_HISTORY

# Zsh completion
autoload -Uz compinit
compinit

# Zsh Autosuggestions
source "$HOME/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh"

# Fzf
source <(fzf --zsh)

# Mise
eval "$(mise activate zsh)"

# Zoxide
eval "$(zoxide init zsh)"

# Utils
source "$HOME/utils.zsh"

# Paths
export PATH="$HOME/bin:$PATH"
export PATH="$HOME/.local/share/mise/shims:$PATH"

export EDITOR="nvim"

# Docker completions
if command -v docker >/dev/null 2>&1; then
  source <(docker completion zsh)
fi
# Kubernetes completions
if command -v kubectl >/dev/null 2>&1; then
  source <(kubectl completion zsh)
fi
# npm completions
if command -v npm >/dev/null 2>&1; then
  source <(npm completion)
fi
# pnpm completions
if command -v pnpm >/dev/null 2>&1; then
  source <(pnpm completion zsh)
fi

# --- Custom stuff

