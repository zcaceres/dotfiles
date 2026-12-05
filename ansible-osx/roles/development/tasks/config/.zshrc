# Claude Code
export CLAUDE_CODE_MAX_OUTPUT_TOKENS=64000
alias cl='claude'

# Homebrew
export PATH="/opt/homebrew/bin:$PATH"

# GNU coreutils (timeout, etc.)
export PATH="/opt/homebrew/opt/coreutils/libexec/gnubin:$PATH"

# fnm (Fast Node Manager)
eval "$(fnm env --use-on-cd --shell zsh)"

# bun completions
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# pnpm
export PNPM_HOME="$HOME/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

[ -f "$HOME/.local/bin/env" ] && . "$HOME/.local/bin/env"
[ -f "$HOME/.deno/env" ] && . "$HOME/.deno/env"

# The next line updates PATH for the Google Cloud SDK.
if [ -f '/opt/homebrew/share/google-cloud-sdk/path.zsh.inc' ]; then . '/opt/homebrew/share/google-cloud-sdk/path.zsh.inc'; fi

# The next line enables shell command completion for gcloud.
if [ -f '/opt/homebrew/share/google-cloud-sdk/completion.zsh.inc' ]; then . '/opt/homebrew/share/google-cloud-sdk/completion.zsh.inc'; fi

# Added by Antigravity
export PATH="$HOME/.antigravity/antigravity/bin:$PATH"
alias gm='gemini'

# Added by Antigravity CLI installer
export PATH="$HOME/.local/bin:$PATH"

# gws — default scopes for auth login
alias gws-login='gws auth login --services drive,sheets,gmail,calendar,tasks,docs,people'

# Allows 1Password to use biometric unlock during CLI calls to op (1password-cli)
export OP_BIOMETRIC_UNLOCK_ENABLED=true
