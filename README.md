# dotfiles <!-- omit in toc -->

<div align="center">

<!-- BEGIN_KICKR_BADGES -->
[![GitLab Issues](https://img.shields.io/gitlab/issues/open/kilianpaquier%2Fdotfiles?gitlab_url=https%3A%2F%2Fgitlab.com&style=for-the-badge)](https://gitlab.com/kilianpaquier/dotfiles/-/work_items)
[![GitLab License](https://img.shields.io/gitlab/license/kilianpaquier%2Fdotfiles?gitlab_url=https%3A%2F%2Fgitlab.com&style=for-the-badge)](https://gitlab.com/kilianpaquier/dotfiles/-/blob/HEAD/LICENSE)
[![GitLab CICD](https://img.shields.io/gitlab/pipeline-status/kilianpaquier%2Fdotfiles?gitlab_url=https%3A%2F%2Fgitlab.com&branch=main&style=for-the-badge)](https://gitlab.com/kilianpaquier/dotfiles/-/pipelines?ref=main)
[![Plumber Score](https://img.shields.io/endpoint?url=https%3A%2F%2Fscore.getplumber.io%2Fgitlab.com%2Fkilianpaquier%2Fdotfiles.json&style=for-the-badge)](https://score.getplumber.io/gitlab.com/kilianpaquier/dotfiles)
<!-- END_KICKR_BADGES -->

</div>

---

- [Install](#install)
  - [Linux](#linux)
  - [Windows](#windows)

A dotfiles repository to manage **Linux** (**WSL** included) and **Windows** machines
with [**chezmoi**](https://www.chezmoi.io), [**mise**](https://mise.jdx.dev/)
and [**Nix home-manager**](https://nix-community.github.io/home-manager/).

Depending on the options, the install sets up:

- **Bash** and **Zsh** on **Linux**, **Git Bash** and **PowerShell** on **Windows**.
- **VS Code** and **Zed**, installed or configured for remote use.
- Desktop applications and development tools.
- Rootless **Docker** or [**Podman**](https://podman.io) containers.
- AI agents and the sandboxes that isolate them.
- An SSH key and a [**gopass**](https://www.gopass.pw) store for your credentials.

Browse every option, tool, credential and agent sandbox in the [documentation](https://dotfiles.kilianpaquier.dev).

## Install

### Linux

```sh
umask 022
sh -c "$(curl -sSL https://get.chezmoi.io)" -- -b $HOME/.local/bin init --branch main https://gitlab.com/kilianpaquier/dotfiles.git
~/.local/bin/chezmoi diff
# ~/.local/bin/chezmoi apply (raw 'chezmoi' binary can be used afterward)
```

```sh
umask 022
sh -c "$(wget -qO- https://get.chezmoi.io)" -- -b $HOME/.local/bin init --branch main https://gitlab.com/kilianpaquier/dotfiles.git
~/.local/bin/chezmoi diff
# ~/.local/bin/chezmoi apply (raw 'chezmoi' binary can be used afterward)
```

### Windows

```ps1
iex "&{$(irm 'https://get.chezmoi.io/ps1')} -b '~/.local/bin' -- init --branch 'main' 'https://gitlab.com/kilianpaquier/dotfiles.git'"
~/.local/bin/chezmoi.exe diff
# ~/.local/bin/chezmoi.exe apply (raw 'chezmoi' binary can be used afterward)
```
