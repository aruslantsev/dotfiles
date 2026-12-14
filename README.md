# dotfiles

Personal user-level configs (editor, tmux, git, htop, mc, shell login/aliases).

**Shell prompt and environment framework live in [beautiful-shell](https://github.com/aruslantsev/beautiful-shell).**  
Install that first (or alongside); it sources `~/.aliases` from this repo via its `02_aliases` hook.

## Install

```bash
./install.sh          # or: ./install.sh --dry-run
```

| Repo path | Installs to |
|-----------|-------------|
| `.nanorc` | `~/.nanorc` |
| `.tmux.conf` | `~/.tmux.conf` |
| `shell/.aliases` | `~/.aliases` |
| `shell/.bash_profile` | `~/.bash_profile` |
| `shell/.bash_logout` | `~/.bash_logout` |
| `shell/.profile` | `~/.profile` |
| `git/.gitconfig` | `~/.gitconfig` |
| `git/ignore.d/*.gitignore` | concatenated → `~/.gitignore` (global excludesfile) |
| `htop/htoprc` | `~/.config/htop/htoprc` |
| `mc/ini` | `~/.config/mc/ini` |

### Identity and signing

1. If missing, `install.sh` copies `git/.gitconfig-local.example` → `~/.gitconfig-local`.
2. Opens `"$EDITOR"` (default `vi`) on `~/.gitconfig-local` — set `name`, `email`, `signingkey` (path to `.pub`).
3. Regenerates `~/.config/git/allowed-signers` from that email + pubkey on every install.

Do not commit filled-in identity or signing keys.

### Global gitignore modules

Edit fragments under `git/ignore.d/`, then re-run `./install.sh`:

| File | Scope |
|------|--------|
| `00-common.gitignore` | OS, IDE, secrets, archives/logs |
| `10-python.gitignore` | venv, bytecode, mypy/pytest, notebooks |
| `20-c.gitignore` | objects, cmake/build noise |
| `30-embedded.gitignore` | STM32 / ESP-IDF / PlatformIO artifacts |

## beautiful-shell

```bash
curl -fsSL https://raw.githubusercontent.com/aruslantsev/beautiful-shell/master/install.sh | sh
```

That installs `~/.beautiful_shell` and appends a hook to `~/.bashrc` / `~/.zshrc`.  
Do **not** look for `shellrc` in this repository — it was moved out.

## Notes

- `shell/.bash_logout` is a **demo**: it runs `ssh-agent -k` when `SSH_AGENT_PID` is set, then clears the terminal. Do **not** install it alongside beautiful-shell’s shared persistent agent — the first bash logout would kill the agent for other sessions. With beautiful-shell, omit this file or keep only `clear`.
- Plasma System Monitor pages live under `system-configs` (Gentoo ExpertBook), not here.
- Linux-oriented tools (htop/mc) are optional on macOS.
