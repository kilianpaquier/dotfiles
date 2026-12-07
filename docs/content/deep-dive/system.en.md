---
description: System configuration, for WSL or servers.
title: System
weight: 10
---

## WSL

The apply detects the distribution and isolates it like a remote server, through an `/etc/wsl.conf` that turns off drive mounts and interop,
enables **systemd** and renames the host.

With **WSL** selected on the **Windows** host, this repository writes a `~/.wslconfig` to limit the endless disk growth and full resource use of distributions:

- Disk capped at 60 GB.
- Half of the memory.
- 75% of the processors.
- 8 GB of swap.
- Unused memory returned gradually.

Add `/etc/wsl.conf` to `~/.config/chezmoi/chezmoiignore` to customize it further without `chezmoi apply` overriding it.

> [!important]
> With interop off, set `"remote.WSL.experimental.scriptLessStartup": true` in **VS Code** settings.

## Remote servers

A server also sets two system settings from its [options](/getting-started/options#machine):

- The hostname, set from `machine.name` with `hostnamectl` and renamed in `/etc/hosts`.
- The timezone, set from `machine.timezone` with `timedatectl`.

Add `/etc/hostname`, `/etc/hosts` or `/etc/localtime` to `~/.config/chezmoi/chezmoiignore` to skip that part (without **sudo**, for instance)
or to keep your own values.
