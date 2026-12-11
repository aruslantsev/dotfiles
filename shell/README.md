# Shell fragments

These are minimal login/alias files. The interactive shell framework (`shellrc`, prompt, PATH hooks, persistent ssh-agent) is in **[beautiful-shell](https://github.com/aruslantsev/beautiful-shell)**.

| File | Role |
|------|------|
| `.aliases` | Shared aliases; beautiful-shell sources `~/.aliases` |
| `.bash_profile` | Login bash → source `~/.bashrc` |
| `.profile` | POSIX login: source `~/.bashrc` when running bash (does not force-exec bash) |
| `.bash_logout` | Clear terminal on logout (does not kill ssh-agent) |

Install via the repo root `./install.sh`, or symlink manually. Then install beautiful-shell for prompt and environment.
