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

This repository sets up **Linux** (**WSL** included) and **Windows** machines,
with [**chezmoi**](https://www.chezmoi.io) for configuration files and **home-manager** for packages.

For more information, see the [documentation](https://dotfiles.kilianpaquier.dev) which lists every option, tool, credential and agent sandbox available.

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
