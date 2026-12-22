---
description: The options provided during install, which you can change at any point afterward.
title: Options
weight: 20
---

The [machine kind](#machine-kind) and the [profile](#profile) decide the choices and defaults of the other options.
You can [change any option](/usage/day-to-day#change-an-option) at any point afterward.

## Machine kind

- `desktop`: installs the shell and the [desktop applications](/deep-dive/tooling#desktop-applications).
- `workstation`: installs the [development tooling](/deep-dive/tooling#mise), the [**gopass**](/usage/credentials#gopass-store) store
  and the **Git** configuration, without the desktop applications (only available on Linux and WSL).
- `server`: adds the hostname and the timezone (only available on Linux remote servers).

## Profile

The `profile` option, `home` or `soprasteria`, sets the defaults of the options below
and picks the [desktop applications](/deep-dive/tooling#desktop-applications) that come with each one.

## Machine

- `machine.name`: the machine's name in its hostname and [SSH key](/usage/credentials#ssh-key) comment.
- [`machine.timezone`](/deep-dive/system#remote-servers): the server's timezone (server only).
- [`wsl`](/deep-dive/system#wsl): installs **WSL** (Windows only).

## Git identity

- [`user.username`](/usage/credentials#ssh-key): your name in commits and in the SSH key.
- [`user.email`](/deep-dive/editors#git): your email in commits (workstation and server only).
- [`git.signoff`](/deep-dive/editors#git): signs off commits with the [DCO](https://developercertificate.org) (workstation and server only).
- [`git.ssh`](/usage/credentials#ssh-key): signs commits with your SSH key (workstation and server only).

## Shell and applications

- [`shell`](/deep-dive/shell): your main shell.
- [`ide`](/deep-dive/editors): your editors (**IntelliJ IDEA** on Windows only).
- [`gaming`](/deep-dive/tooling#desktop-applications): gaming apps and hardware monitoring tools (Windows with `home` only).
- [`office.apps`](/deep-dive/tooling#desktop-applications): the **Office** apps (Windows only).
- [`office.license`](/deep-dive/tooling#desktop-applications): your **Office** license, asked once you pick an app in `office.apps` (Windows only).

## Development tooling

These options only exist on a workstation or a server.

- [`ai.runtimes`](/deep-dive/agents): your agent runtimes.
- [`ai.plugins`](/deep-dive/agents#components): the extra plugins of every runtime (asked once a runtime is selected).
- [`ai.sandboxes`](/deep-dive/agents#sandboxing): the sandboxes to configure (asked once a runtime is selected).
- [`container.runtimes`](/deep-dive/containers): your rootless container runtimes, **Docker** being required when you select the **sbx** sandbox.
- [`container.engine`](/deep-dive/containers): the runtime your tools use, asked only when you pick two.
- [`tools.mise`](/deep-dive/tooling#mise): the tool bundles.
