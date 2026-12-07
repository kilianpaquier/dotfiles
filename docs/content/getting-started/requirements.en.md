---
description: Packages to install before running the install.
title: Requirements
weight: 10
---

## Linux and WSL

You need **sudo**, since the install creates `/nix` and some options run root-only steps.
The commands below install the other tools it relies on, such as `xz` for **Nix** and `ssh-keygen`.

> [!warning]
> For now, **NixOS** and **Alpine** aren't supported.

{{< tabs >}}
{{< tab name="Debian, Ubuntu" >}}

```sh
sudo apt-get install -y curl openssh-client wget xz-utils
```

{{< /tab >}}
{{< tab name="Fedora, RHEL" >}}

```sh
sudo dnf install -y curl openssh-clients wget xz
```

{{< /tab >}}
{{< tab name="Arch" >}}

```sh
sudo pacman -S --needed --noconfirm curl openssh wget xz
```

{{< /tab >}}
{{< /tabs >}}

## Windows

Only **PowerShell** and [**winget**](https://learn.microsoft.com/windows/package-manager/winget/) are needed,
which recent versions of **Windows** install by default.
