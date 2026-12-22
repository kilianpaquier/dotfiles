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

An installed [**Zed**](https://zed.dev) reads its theme, editor settings and key bindings from two files next to your own `settings.json`,
where the apply only turns off extension suggestions.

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
- A [DCO](https://developercertificate.org) sign-off on commits, with each repository's own `user.name` and `user.email`, or those prompted at install when it sets none.
- The [**gopass**](/usage/credentials#gopass-store) credential helper.

The `~/.config/git/ignore` file keeps agent and tool state, as well as files named `*.local` or `*.local.*`, out of every repository.

{{< /tab >}}
{{< tab name="Windows" >}}

The **Git** installer sets the `main` default branch, fast-forward-only pulls, the external OpenSSH and **VS Code** as editor when chosen, otherwise **Vim**.

{{< /tab >}}
{{< /tabs >}}
