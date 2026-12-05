# Dotfiles — macOS & Linux Machine Setup

Tools, configs, and Ansible playbooks to reconstruct my development environment on a new machine.

Last updated for: macOS 27.2.1 (Apple Silicon / `arm64`)

## Quick Start

- **macOS:** `./setup-osx.sh`
- **Linux:** `./setup-linux.sh`

These scripts install Homebrew (on macOS), Ansible, and the `community.general` collection, then run the local Ansible playbook.

The source of truth for all automated packages, apps, runtimes, and dotfiles is [`ansible-osx/roles/development/tasks/main.yml`](ansible-osx/roles/development/tasks/main.yml) (Homebrew taps/formulae/casks, `fnm`/Node, Bun globals, Cargo crates, `uv` Python tools, Claude Code, cross-agent skills, and app/CLI configs).

## Manual & Mac App Store Apps

Install these manually or from the Mac App Store (not managed via Homebrew Cask):

- **Amazon Kindle** (Mac App Store)
- **DaVinci Resolve**
- **Delta**
- **Paper**
- **Poolside**
- **Xcode** (Mac App Store)

## Post-Setup Steps

1. **Antigravity CLI (`agy`)**: Install via the Antigravity CLI installer (adds `~/.local/bin/agy`).
2. **Secrets & API keys**: Store API keys in `~/.env` (uncomment the `source ~/.env` line in `~/.zprofile`) or 1Password (`op`). Do not commit secrets to dotfiles.
3. **Google Workspace CLI (`personal-gws`)**: Sign into 1Password CLI (`op`) with biometric unlock enabled. To renew OAuth consent via `personal-gws-login`, set `PERSONAL_GWS_OP_CLIENT_ITEM` (and optionally `PERSONAL_GWS_EMAIL`) in your environment.
4. **GitHub CLI**: Run `gh auth login`, then re-run `gh extension install github/gh-copilot` and `gh extension install github/gh-stack` if they skipped during setup.
5. **Zed Context7 MCP**: Add your Context7 API key in `~/.config/zed/settings.json` if needed (left commented in the template).
6. **PostgreSQL (optional)**: `postgresql@18` is installed but not auto-started. Run `brew services start postgresql@18` if you want it running on login.
7. **SSH**: Configure `~/.ssh/config` and SSH keys manually per machine (intentionally excluded from this repo).

## macOS Security & Privacy Checklist

- Privacy & Security > Allow applications from: App Store and known developers
- Lock Screen > Require password immediately after screen saver begins or display is turned off
- Network > Firewall > On
