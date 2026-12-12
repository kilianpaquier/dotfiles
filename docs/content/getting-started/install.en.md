---
description: Run one command to set up your Linux or Windows machine.
title: Install
weight: 30
---

Once the [requirements](/getting-started/requirements) are installed, run the command for your system.
It installs [**chezmoi**](https://www.chezmoi.io/), clones `kilianpaquier/dotfiles` and asks you to choose the [options](/getting-started/options) for this machine.

{{< tabs >}}
{{< tab name="Linux" >}}

Run either block, depending on whether you have `curl` or `wget`:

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

Once you've reviewed the changes `diff` shows, run the `apply` line.

> [!note]
> When it finishes, open a new terminal to load your new shell profile.

{{< /tab >}}
{{< tab name="Windows" >}}

```ps1
iex "&{$(irm 'https://get.chezmoi.io/ps1')} -b '~/.local/bin' -- init --branch 'main' 'https://gitlab.com/kilianpaquier/dotfiles.git'"
~/.local/bin/chezmoi.exe diff
# ~/.local/bin/chezmoi.exe apply (raw 'chezmoi' binary can be used afterward)
```

Once you've reviewed the changes `diff` shows, run the `apply` line.

{{< /tab >}}
{{< /tabs >}}
