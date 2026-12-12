---
cascade:
  sidebar:
    open: true
  type: docs
title: Dotfiles
type: docs
---

A dotfiles repository to manage **Linux** and **Windows** machines
with [**chezmoi**](https://www.chezmoi.io/), [**mise**](https://mise.jdx.dev/)
and [**Nix home-manager**](https://nix-community.github.io/home-manager/).

Depending on the options, the install sets up:

- **Bash** and **Zsh** on **Linux**, **Git Bash** and **PowerShell** on **Windows**.
- **VS Code** and **Zed**, installed or configured for remote use.
- Desktop applications and development tools.
- Rootless **Docker** or [**Podman**](https://podman.io) containers.
- AI agents and the sandboxes that isolate them.
- An SSH key and a [**gopass**](https://www.gopass.pw) store for your credentials.

> [!important]
> Use [**Windows Subsystem for Linux**](https://learn.microsoft.com/windows/wsl/) (**WSL**) or a remote **Linux** server as your development machine,
> since **Windows** can't be one.

## Explore

{{< children >}}
