---
description: Breaking changes and the steps to run on an existing machine.
title: Changelog
weight: 40
---

## 2026-12-17

### Breaking changes

On **Windows**, you must use [**winget**](https://learn.microsoft.com/windows/package-manager/winget/) to install **chezmoi**.
Run this command on an existing machine:

```ps1
winget install -e --id twpayne.chezmoi
```

Then run the update, the init and the apply in a new terminal:

```ps1
chezmoi update
chezmoi init
chezmoi apply
```

## 2026-12-13

### Breaking changes

[**APM**](https://github.com/microsoft/apm) now:

- Writes the language server settings of **Claude Code**, **Copilot** and **OpenCode**.
- Installs the `rules` instructions through the `reins-rules` agent plugin.

Run these commands in this order on an existing machine:

```sh
rm -f ~/.copilot/lsp-config.json ~/.claude/rules/*.instructions.md ~/.copilot/instructions/*.instructions.md
vim ~/.config/chezmoi/chezmoiignore # remove .claude/rules and .copilot/instructions, since chezmoi no longer manages them
chezmoi update
chezmoi init
chezmoi edit-config # add reins-rules to ai.plugins to keep the rules
chezmoi apply
```

## 2026-12-09

### Breaking changes

The **mise** [secrets file](/usage/credentials#secrets-file) moves from `~/.config/mise/config.secrets.toml` to `config.host.toml`.
Run these commands in this order on an existing machine:

```sh
mv ~/.config/mise/config.secrets.toml ~/.config/mise/config.host.toml
chezmoi update
chezmoi init
chezmoi apply
```

## 2026-11-15

### Breaking changes

Run these commands in this order on an existing machine:

```sh
mkdir -p ~/.local/state/nix
mv ~/.nix-profile ~/.local/state/nix/profile
mv ~/.nix-defexpr ~/.local/state/nix/defexpr
mv ~/.nix-channels ~/.local/state/nix/channels
mv ~/.config/mise/conf.d/00-secrets.toml ~/.config/mise/config.secrets.toml
chezmoi update
chezmoi init
NIX_CONFIG="use-xdg-base-directories = true" chezmoi apply
~/.local/state/nix/profile/bin/mise reshim --force
```

Then open a new login shell, and reload your IDE window.
