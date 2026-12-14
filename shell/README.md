# Shell fragments

These are minimal login/alias files. The interactive shell framework (`shellrc`, prompt, PATH hooks, persistent ssh-agent) is in **[beautiful-shell](https://github.com/aruslantsev/beautiful-shell)**.

| File | Role |
|------|------|
| `.aliases` | Shared aliases; beautiful-shell sources `~/.aliases` |
| `.bash_profile` | Login bash → source `~/.bashrc` |
| `.profile` | POSIX login: source `~/.bashrc` when running bash (does not force-exec bash) |
| `.bash_logout` | Demo logout: kills ssh-agent if `SSH_AGENT_PID` is set, then `clear`. Incompatible with beautiful-shell’s shared agent — do not use both as-is |

Install via the repo root `./install.sh`, or symlink manually. Then install beautiful-shell for prompt and environment.
