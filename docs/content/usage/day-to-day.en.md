---
description: Pull new changes, review them and apply them.
title: Day to day
weight: 10
---

For security and to stay non-intrusive, `chezmoi update` only pulls the changes for you to review before applying them.

Running `chezmoi update --init` pulls the remote changes while keeping your edits in the source directory,
and regenerates your configuration, which only asks about options added since your last run.

```sh
chezmoi update --init
```

Then, `chezmoi diff` shows what `apply` would change.

```sh
chezmoi diff
```

The `chezmoi apply` command makes these changes, asking before it overwrites a file you edited by hand.

```sh
chezmoi apply
```

## Change an option

To change one of the [options](/getting-started/options) you already picked, run `chezmoi init --prompt`, then `chezmoi apply`.

```sh
chezmoi init --prompt
chezmoi apply
```

> [!warning]
> Back up what you want to keep, app profiles and agent sessions included,
> before deselecting an option or changing the profile or machine kind, which deletes the data of the tools involved at the next apply.

## Automatic updates

Besides `chezmoi update`, these updates run on their own:

- The [**mise**](https://mise.jdx.dev) tool manager keeps itself and your tools up to date.
- The [**home-manager**](https://nix-community.github.io/home-manager/) packages upgrade every day.
