---
description: Manage your SSH key, your gopass store and your tools' tokens.
title: Credentials
weight: 20
---

## SSH key

The first apply generates an [Ed25519](https://ed25519.cr.yp.to/) SSH key on every machine, whatever its kind or profile,
saved as `~/.ssh/id_ed25519` with `~/.ssh/id_ed25519.pub` for its public part.
Whether you use it is up to you.

The key comment is built from `<user.username>@<machine.name>`, two options you answer on the first init.
To change the comment, [change these options](/usage/day-to-day#change-an-option), since the next apply rewrites the comment from them.

The ssh-agent keeps the key for one hour once **Git** adds it, which happens on the first SSH action such as `fetch`, `pull` or `push`,
and on the first commit or tag it signs when you selected the [`git.ssh`](/getting-started/options#git-identity) option.

## Gopass store

The first apply sets up [**gopass**](https://www.gopass.pw) as the **Git** credential helper for HTTPS remotes
and [Secret Service](https://specifications.freedesktop.org/secret-service/latest/) provider, which secures the credentials of standalone tools
such as [**gh**](https://cli.github.com), [**glab**](https://gitlab.com/gitlab-org/cli), **Docker** and [**Podman**](https://podman.io).

> [!note]
> - The first apply creates the store and asks up to three times for a passphrase that **must not be empty**.
> - A `docker login` made before your first apply stays in `~/.docker/config.json` until you log out and log in again.

### Unlock the agent

Tools can't read their tokens while the **gopass** agent is locked, which it is at each login and an hour after each unlock.

In a terminal, tools like **Git** ask for your passphrase on their own,
whereas elsewhere these commands unlock the agent, show how long it stays open or lock it early:

```sh
gopass age agent unlock
gopass age agent status
gopass age agent lock
```

While it's locked, the tools that can't ask for the passphrase fail.

- In **VS Code**, **Git** asks for a username and password, as if you weren't signed in.
- Both **gh** and **glab** report a missing token.
- Logins and pulls from a private registry fail with **Docker** and **Podman**.

### Recreating the store after a bad passphrase

Remove what the failed attempt left behind, which holds no secret yet, because the first apply only creates the store when none exists:

```sh
rm -rf ~/.config/gopass ~/.local/share/gopass ~/.cache/gopass
```

The next `chezmoi apply` then creates the store again, since a missing store makes it rerun the store setup.

## Secrets file

For security, store tokens, passwords and passphrases in **gopass** (`gopass insert <path>`) rather than raw in your shell files
or the `[env]` section of [**mise**](https://mise.jdx.dev), and use the `~/.config/mise/config.host.toml` to read each one **only** when a given command starts,
such as `claude` for `CLAUDE_CODE_OAUTH_TOKEN`:

```toml
[wrappers.claude.env]
CLAUDE_CODE_OAUTH_TOKEN = "{{ exec(command='gopass show -o anthropic.com/oauth-token') }}"

[wrappers.chezmoi.env]
GITHUB_TOKEN = "{{ exec(command='gopass show -o github.com/token') }}"
```

To make tokens easier to use, `config.host.toml` lists each wrapper token below, filled in when its sandbox token has a `command`, empty otherwise.

| Wrapper           | Keys                                                                                           |
| ----------------- | ---------------------------------------------------------------------------------------------- |
| `chezmoi`, `mise` | `GITHUB_TOKEN`                                                                                 |
| `claude`          | `ANTHROPIC_API_KEY`, `ANTHROPIC_AUTH_TOKEN`, `CLAUDE_CODE_OAUTH_TOKEN`                         |
| `copilot`         | `COPILOT_GITHUB_TOKEN`                                                                         |
| `ctx7`            | `CONTEXT7_API_KEY`                                                                             |
| `opencode`, `pi`  | `ANTHROPIC_API_KEY`, `ANTHROPIC_AUTH_TOKEN`, `CLAUDE_CODE_OAUTH_TOKEN`, `COPILOT_GITHUB_TOKEN` |
| `sbx`             | None, **sbx** stores its tokens with `sbx secret`                                              |
| `srt`, `msb`      | Tokens [declared for the sandboxes](/usage/sandboxes#secure-accesses)                          |
