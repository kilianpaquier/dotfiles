---
description: Editor and Git settings.
title: Editors and Git
weight: 60
---

Each editor you [pick during the install](/getting-started/options#shell-and-applications), **VS Code** by default plus **Zed** with the `home` profile,
is either installed or configured for remote use, as is **Git**.

## VS Code

An installed [**VS Code**](https://code.visualstudio.com) keeps your own settings, since the apply installs only the application.

For remote use, the apply sets the Machine settings of the **VS Code** server:

- The **Git** commands you run in its terminal edit their messages in **VS Code**.
- The terminal opens the shell you chose.
- The AI features stay off unless you chose **Copilot**, which then gets the commands and hosts your agents may use.
- The **Claude Code** extension runs through its [wrapper](/usage/credentials#secrets-file).

The `code` command opens files in your last **VS Code** window, even from a terminal outside the editor.

## Zed

An installed [**Zed**](https://zed.dev) reads its theme, editor settings and key bindings from two files next to your own `settings.json`.

For remote use, the apply merges these settings into your `settings.json`:

- The same editor settings.
- An agent for each runtime you chose.
- The AI features stay off when you chose no runtime.
- The terminal opens the shell you chose.

## Git

{{< tabs >}}
{{< tab name="Linux" >}}

The `~/.config/git/config` file holds these settings:

- Your name and email.
- The `main` default branch.
- Remote branches created on the first push.
- The [**gopass**](/usage/credentials#gopass-store) credential helper.

A global ignore file also keeps agent local files and tool state out of every repository.
To keep your own **Git** configuration, add `.config/git/config` to `~/.config/chezmoi/chezmoiignore`.

{{< /tab >}}
{{< tab name="Windows" >}}

The **Git** installer sets the `main` default branch, fast-forward-only pulls, the external OpenSSH and **VS Code** as editor when chosen, otherwise **Vim**.

{{< /tab >}}
{{< /tabs >}}
