---
description: Bash and Zsh on Linux, Git Bash and PowerShell on Windows.
title: Shell
weight: 20
---

## Linux

Since your shell files link into this repository's `symlinks/`, your edits land in the repository, where `chezmoi update` stashes then reapplies them.

### Bash

The **Bash** files are linked whichever shell you choose:

```tree
~/
├── .bash_aliases # aliases for both shells
├── .bash_logout  # clears the console when a login shell exits
├── .bashenv      # loads .profile for non-interactive Bash
├── .bashrc       # interactive Bash: history, prompt and completion
└── .profile      # PATH, umask and the mise environment, for both shells
```

### Zsh

**Zsh** comes with [**zsh4humans**](https://github.com/romkatv/zsh4humans) for autosuggestions, syntax highlighting and **fzf** completion,
and reuses the **Bash** `.profile` and `.bash_aliases` to keep one environment and set of aliases for both shells:

```tree
~/
├── .env.zsh  # zsh4humans settings, Zsh plugins and ZSH_COMPLETIONS
├── .zlogout  # clears the console when a login shell exits
├── .zprofile # loads .profile
└── .zshrc    # interactive Zsh, loads .bash_aliases
```

Your login shell stays as it is unless you accept the change **zsh4humans** offers during its setup, which needs `sudo`.

By default, `~/.env.zsh` loads these [plugins](https://github.com/kilianpaquier/zsh-plugins) for day-to-day development:

- [`completions`](https://github.com/kilianpaquier/zsh-plugins#completions)
- [`disk-cleanup`](https://github.com/kilianpaquier/zsh-plugins#disk-cleanup)
- [`gpg-edit`](https://github.com/kilianpaquier/zsh-plugins#gpg-edit)
- [`highlight-styles`](https://github.com/kilianpaquier/zsh-plugins#highlight-styles)
- [`history`](https://github.com/kilianpaquier/zsh-plugins#history)
- [`release-sync`](https://github.com/kilianpaquier/zsh-plugins#release-sync)

### Aliases

Both **Bash** and **Zsh** load these aliases from `~/.bash_aliases`, each tool alias only once its tool is installed:

| Alias   | Runs                 |
| ------- | -------------------- |
| `ls`    | `ls --color=auto`    |
| `dir`   | `dir --color=auto`   |
| `vdir`  | `vdir --color=auto`  |
| `grep`  | `grep --color=auto`  |
| `fgrep` | `fgrep --color=auto` |
| `egrep` | `egrep --color=auto` |
| `ll`    | `ls -l`              |
| `la`    | `ls -A`              |
| `lla`   | `ls -lart`           |
| `l`     | `ls -CF`             |
| `dc`    | `docker compose`     |
| `gcl`   | `gitlab-ci-local`    |
| `k`     | `kubectl`            |
| `pc`    | `podman compose`     |
| `tf`    | `terraform`          |

## Windows

Since **Windows** isn't available as a development environment, this repository only tunes **Git Bash** and **Windows Terminal**:

- **Windows Terminal** opens **Git Bash** or **PowerShell** by default, following your shell choice.
- The `.inputrc` file turns off the bell, which flashes **Windows Terminal**.
- The prompt shows your username, your machine name, the current directory and the **Git** branch.
