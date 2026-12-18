# dotfiles

Personal dotfiles managed with [`chezmoi`](https://www.chezmoi.io/).

## What's Tracked

- **`dot_config/` (`~/.config/`)**
  - **Shell & Prompt**: `fish` (`config.fish`, `conf.d/`, `functions/`, `completions/`), `atuin`, `starship`
  - **Terminals & Multiplexer**: `ghostty`, `kitty`, `zellij`
  - **Editor**: `helix` (`config.toml`, `languages.toml`)
  - **VCS & GitHub**: `git`, `jj`, `gh`, `gh-dash`
  - **AI & Coding Tools**: `dirge` (config + prompt templates), `opencode`
  - **Dev Tools & Misc**: `bat` (with Catppuccin themes), `containers`, `kn`, `marimo`, `mise`, `mitos`, `posting`, `sofka`
- **`dot_claude/private_settings.json` (`~/.claude/settings.json`)** — Claude Code configuration
- **`dot_codex/private_config.toml` (`~/.codex/config.toml`)** — Codex CLI configuration

## Credentials & Ignored State

- **Secrets**: No API keys or tokens are stored in this repository, and `chezmoi`'s built-in secret scanner is enforced (`[add] secrets = "error"` in `.chezmoi.toml.tmpl`).
  - Local gateway configuration and `AGY_LLM_GATEWAY_API_KEY` live in `~/.config/fish/agy.fish` (excluded via `.chezmoiignore`).
  - `opencode`, Claude Code (`customHeadersHelper`), and Codex (`env_http_headers`) all read `AGY_LLM_GATEWAY_API_KEY` dynamically from the environment.
- **Excluded Paths**: `.chezmoiignore` skips credentials (`gcloud/`, `op/`, `gh/hosts.yml`, `containers/auth.json`, `fish/agy.fish`), caches/receipts (`fish_variables`, `jj/repos/`, `opencode/node_modules/`, `uv/`, `vllm/`, `zed/`), temporary/lock files, and this `README.md`.

## Setup on a New Machine

1. Install `chezmoi` (e.g., via `mise` or `brew`).
2. Initialize and apply the dotfiles:
   ```fish
   chezmoi init --apply https://github.com/s-sajid-ali/dotfiles.git
   ```
3. Create `~/.config/fish/agy.fish` with your local `AGY_LLM_GATEWAY_*` environment variables.

## Syncing Updates

`.chezmoi.toml.tmpl` enables `autoCommit = true` and `autoPush = true`:

- **Capture & push local edits**:
  ```fish
  chezmoi add -q ~/.config ~/.claude/settings.json ~/.codex/config.toml
  ```
  *(This also runs automatically at the end of `update-all.fish`.)*
- **Pull & apply remote changes**:
  ```fish
  chezmoi update
  ```
- **Preview pending diffs before applying**:
  ```fish
  chezmoi diff
  ```
