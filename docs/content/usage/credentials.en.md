---
description: Manage your SSH key, your gopass store and your tools' tokens.
title: Credentials
weight: 20
---

## SSH key

The first apply generates an [Ed25519](https://ed25519.cr.yp.to/) SSH key on every machine,
saved as `~/.ssh/id_ed25519` with its public part in `~/.ssh/id_ed25519.pub`.

The key comment is `<user.username>@<machine.name>`, which the next apply rewrites once you [change these options](/usage/day-to-day#change-an-option).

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

Remove what the failed attempt left behind, which holds no secret yet:

```sh
rm -rf ~/.config/gopass ~/.local/share/gopass ~/.cache/gopass
```

The next `chezmoi apply` creates the store again.

## Secrets file

Store tokens, passwords and passphrases in **gopass** (`gopass insert <path>`)
rather than raw in your shell files or the `[env]` section of [**mise**](https://mise.jdx.dev),
then read each one in `~/.config/mise/config.host.toml` **only** when its command starts:

```toml
[wrappers.claude.env]
CLAUDE_CODE_OAUTH_TOKEN = "{{ exec(command='gopass show -o anthropic.com/oauth-token') }}"

[wrappers.chezmoi.env]
GITHUB_TOKEN = "{{ exec(command='gopass show -o github.com/token') }}"
```

Your `config.host.toml` already lists each sandbox token in its wrapper, filled in when the token has a `command`.

| Wrapper          | Keys                                                                                           |
| ---------------- | ---------------------------------------------------------------------------------------------- |
| `chezmoi`        | `GITHUB_TOKEN`                                                                                 |
| `claude`         | `ANTHROPIC_API_KEY`, `ANTHROPIC_AUTH_TOKEN`, `CLAUDE_CODE_OAUTH_TOKEN`                         |
| `copilot`        | `COPILOT_GITHUB_TOKEN`                                                                         |
| `ctx7`           | `CONTEXT7_API_KEY`                                                                             |
| `opencode`, `pi` | `ANTHROPIC_API_KEY`, `ANTHROPIC_AUTH_TOKEN`, `CLAUDE_CODE_OAUTH_TOKEN`, `COPILOT_GITHUB_TOKEN` |
| `sbx`            | None, **sbx** stores its tokens with `sbx secret`                                              |
| `srt`, `msb`     | Tokens [declared for the sandboxes](/usage/sandboxes#secure-accesses)                          |

For **GitHub** and **GitLab**, fill the empty `credential_command` of your `config.host.toml`, as **mise** updates tools from their shims outside any wrapper:

```toml
[settings.github]
credential_command = "gopass show -o github.com/token"

[settings.gitlab]
credential_command = "gopass show -o gitlab.com/token"
```
