# dotfiles

My bash dotfiles for macOS and Linux, including GitHub Codespaces. The layout and the bootstrap script are borrowed from [mathiasbynens/dotfiles](https://github.com/mathiasbynens/dotfiles).

## Installation

**Warning:** the bootstrap script copies everything in this repo into your home directory and overwrites any existing files with the same names. Read the files first.

```bash
git clone git@github.com:upodroid/dotfiles.git && cd dotfiles && source bootstrap.sh
```

To update later, `cd` into the repo and run the same command. It pulls the latest changes and copies them into `~` again. Pass `--force` (or `-f`) to skip the confirmation prompt:

```bash
set -- -f; source bootstrap.sh
```

### Install Homebrew packages

On a new machine, pass `--brew`. It installs Homebrew if it's missing, then installs everything in the Brewfile before copying the dotfiles:

```bash
set -- --brew; source bootstrap.sh
```

The flags can be combined (`set -- -f --brew`). If Homebrew is already installed, you can run `brew bundle --file=Brewfile` on its own instead.

The Brewfile also installs Go tools (for example `powerline-go`, which draws the prompt) and kubectl plugins through krew.

The Homebrew installer runs without its "Press RETURN" prompt. It does need sudo, so you may be asked for your password once at the start.

### Linux and GitHub Codespaces

The bootstrap also works on Linux. Homebrew installs to `/home/linuxbrew/.linuxbrew`, and `brew bundle` skips the casks that only run on macOS. If `rsync` isn't installed, the script copies the files with `tar` instead.

## What's in here

| File                              | Purpose                                                                                                    |
| --------------------------------- | ---------------------------------------------------------------------------------------------------------- |
| `.bash_profile`                   | Loads the files below, then sets up fzf, nvm, kubectl aliases and gcloud completion                        |
| `.bashrc`                         | Loads `.bash_profile` in interactive non-login shells                                                      |
| `.path`                           | `$PATH` setup for Homebrew, Go, krew, gcloud, libpq, Docker and `~/.local/bin`                             |
| `.exports`                        | Environment variables (`EDITOR`, nvm, tenv)                                                                |
| `.bash_prompt`                    | powerline-go prompt                                                                                        |
| `.aliases`                        | General aliases, mostly from mathiasbynens/dotfiles                                                        |
| `.kubectl_aliases`                | [ahmetb/kubectl-aliases](https://github.com/ahmetb/kubectl-aliases) (Apache 2.0)                           |
| `.gitconfig`                      | Git configuration                                                                                          |
| `.ssh/config`                     | SSH client settings (no hosts or keys); bootstrap sets `~/.ssh` to 700, config 600                         |
| `.config/ghostty/config`          | Ghostty terminal font, theme and SSH integration                                                           |
| `.config/opencode/opencode.jsonc` | opencode MCP servers (GitHub, gcloud, Cloud Observability, rea), Datadog plugin and a local model provider |
| `Brewfile`                        | Homebrew formulae, casks, Go tools and krew plugins                                                        |
| `bootstrap.sh`                    | Copies the dotfiles into `~`; `--brew` also installs Homebrew and the Brewfile                             |

### Machine-specific settings in `~/.extra`

If `~/.extra` exists, `.bash_profile` sources it after everything else. Use it for secrets and per-machine settings that shouldn't be committed. It is listed in `.gitignore`.

```bash
export GITHUB_TOKEN="..."
```
