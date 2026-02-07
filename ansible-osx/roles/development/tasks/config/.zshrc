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
[ -s "/Users/zachcaceres/.bun/_bun" ] && source "/Users/zachcaceres/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# pyenv
export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init -)"


# pnpm
export PNPM_HOME="/Users/zachcaceres/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

. "$HOME/.local/bin/env"
. "/Users/zachcaceres/.deno/env"
# The next line updates PATH for the Google Cloud SDK.
if [ -f '/opt/homebrew/share/google-cloud-sdk/path.zsh.inc' ]; then . '/opt/homebrew/share/google-cloud-sdk/path.zsh.inc'; fi

# The next line enables shell command completion for gcloud.
if [ -f '/opt/homebrew/share/google-cloud-sdk/completion.zsh.inc' ]; then . '/opt/homebrew/share/google-cloud-sdk/completion.zsh.inc'; fi

# Added by Antigravity
export PATH="/Users/zachcaceres/.antigravity/antigravity/bin:$PATH"
