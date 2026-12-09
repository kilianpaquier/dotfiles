---
description: Isolate agents and untrusted commands.
title: Sandboxes
weight: 30
---

An unsandboxed agent or install script runs with your full access, able to read the tokens in your environment and files,
damage your projects or home and send anything to any host.

That's why this repository sets up [shared and isolated](/deep-dive/agents#sandboxing) sandboxes, so that you match the isolation to how far you trust the task.

> [!note]
> Each run starts from your current agent settings and harness, with no apply needed after installing a new skill, agent or hook.

## Choose an isolated sandbox

| Difference                          | **sbx**              | **microsandbox**   |
| ----------------------------------- | -------------------- | ------------------ |
| Commit signing                      | Yes                  | No                 |
| A fresh microVM on each run         | No                   | Yes                |
| Tokens                              | Stored once at apply | Read at each start |
| A limit of 1 CPU and 1 GB of memory | No                   | Yes                |
| An idle timeout of 10 minutes       | No                   | Yes                |

Kernel isolated sandboxes need your user in the `kvm` group, which takes effect at your next login:

```sh
sudo usermod -aG kvm "$USER"
```

They also build their base image with your [container runtime](/deep-dive/containers), **Docker** or **Podman**.

## Secure accesses

Your sandboxes already reach common registries and documentation sites, but no model API or login page.
Before your first run, add your agent's sign-in [preset](#presets) and any host or token to `~/.config/chezmoi/sandbox.local.yaml`, then run `chezmoi apply`:

```yaml
# Presets you can enable, all listed in the file's comments
presets:
  - claude-oauth-token
  - github-gh

# Hosts agents authenticate on (login, API endpoints)
auth_domain:
  - sso.example.com

# Hosts agents download from (registries, mirrors)
dl_domain:
  - mirror.example.com

# Hosts agents fetch without asking
fetch_domain:
  - docs.example.com

# Tokens without a preset, a preset with the same token wins
credentials:
  GITLAB_TOKEN:
    command: gopass show -o gitlab.corp.example/api-token # optional, reads the token instead of asking for it
    hosts:
      - gitlab.corp.example
    prefix: glpat- # optional, start of the placeholder for tools that check it
```

When a token has no `command`, `chezmoi apply` asks for its value and stores it for **sbx**,
whereas **srt** and **microsandbox** read it from their wrappers in the [secrets file](/usage/credentials#secrets-file).

### Presets

Presets are predefined credentials or host groups, which make each authentication method or language of your development environment easier to set up.

| Preset                 | Token                                                             | Hosts                                                        |
| ---------------------- | ----------------------------------------------------------------- | ------------------------------------------------------------ |
| `ai-docs`              | None, docs                                                        | Docs of agent runtimes and AI tools                          |
| `anthropic-api-key`    | `ANTHROPIC_API_KEY`                                               | `api.anthropic.com`                                          |
| `anthropic-auth-token` | `ANTHROPIC_AUTH_TOKEN`                                            | `api.anthropic.com`                                          |
| `anthropic-aws`        | `ANTHROPIC_AWS_API_KEY`                                           | `*.api.aws`                                                  |
| `anthropic-foundry`    | `ANTHROPIC_FOUNDRY_API_KEY`                                       | `*.services.ai.azure.com`                                    |
| `aws-bedrock-token`    | `AWS_BEARER_TOKEN_BEDROCK`                                        | `*.amazonaws.com`                                            |
| `aws-keys`             | `AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`, `AWS_SESSION_TOKEN` | `*.amazonaws.com`                                            |
| `azure-login`          | None, a login                                                     | `*.services.ai.azure.com`, `login.microsoftonline.com`       |
| `claude-login`         | None, a login                                                     | `claude.ai`, `platform.claude.com`                           |
| `claude-oauth-token`   | `CLAUDE_CODE_OAUTH_TOKEN`                                         | `api.anthropic.com`                                          |
| `copilot-gh`           | `COPILOT_GITHUB_TOKEN`, read from `gh auth token`                 | `githubcopilot.com`, `*.githubcopilot.com`, `api.github.com` |
| `copilot-token`        | `COPILOT_GITHUB_TOKEN`                                            | `githubcopilot.com`, `*.githubcopilot.com`, `api.github.com` |
| `dart`                 | None, registries and docs                                         | Dart and Flutter                                             |
| `dotfiles-docs`        | None, docs                                                        | Docs researched for this repository                          |
| `dotnet`               | None, registries and docs                                         | .NET                                                         |
| `gemini-api-key`       | `GEMINI_API_KEY`                                                  | `generativelanguage.googleapis.com`                          |
| `github-gh`            | `GITHUB_TOKEN`, read from `gh auth token`                         | `api.github.com`, `uploads.github.com`                       |
| `github-token`         | `GITHUB_TOKEN`                                                    | `api.github.com`, `uploads.github.com`                       |
| `gitlab-token`         | `GITLAB_TOKEN`                                                    | `gitlab.com`                                                 |
| `go`                   | None, registries and docs                                         | Go                                                           |
| `google-api-key`       | `GOOGLE_API_KEY`                                                  | `generativelanguage.googleapis.com`                          |
| `google-login`         | None, a login                                                     | `aiplatform.googleapis.com`, `oauth2.googleapis.com`         |
| `java`                 | None, registries and docs                                         | Java, Kotlin and Spring                                      |
| `javascript`           | None, registries and docs                                         | JavaScript and TypeScript                                    |
| `openai-api-key`       | `OPENAI_API_KEY`                                                  | `api.openai.com`                                             |
| `openai-login`         | None, a login                                                     | `api.openai.com`, `auth.openai.com`, `chatgpt.com`           |
| `php`                  | None, registries and docs                                         | PHP                                                          |
| `python`               | None, docs                                                        | Python                                                       |
| `ruby`                 | None, registries and docs                                         | Ruby                                                         |
| `rust`                 | None, registries and docs                                         | Rust                                                         |

## Kernel shared sandboxes

The command runs on your machine with [limited access](/deep-dive/agents#kernel-shared-level) to your files and the network.

### Sandbox Runtime

Put `srt` in front of your agent's command, or of any other command you want to isolate, such as `npm install`:

```sh
srt claude # or copilot, opencode, pi
srt npm install
```

## Kernel isolated sandboxes

The command runs in a [microVM](/deep-dive/agents#kernel-isolated-level) with its own kernel.

### Docker Sandboxes

The first apply asks you to sign **sbx** in to **Docker**, and every apply after a [token](#secure-accesses) change replaces the tokens whose settings changed.
Start your agent from a project, or `shell` for any other command:

```sh
sbx run claude # or copilot, opencode, pi, shell
```

To reuse a sandbox, create it once with `sbx create` (named `<agent>-<directory>` without `--name`),
then attach to it with `sbx run --name`:

```sh
sbx create --name my-project claude
sbx run --name my-project
```

To pull or push private **Docker** images, store the registry login once, before creating the sandbox, which then logs in without seeing the password:

```sh
sbx secret set --registry registry.example.com --all-sandboxes
```

### Microsandbox

Start your agent from a project with the configuration that `chezmoi apply` writes for it, which runs the agent by default,
or any other command you want to isolate with `shell.yaml`:

```sh
msb run --conf ~/.config/sandboxes/microsandbox/claude.yaml # or copilot, opencode, pi
msb run --conf ~/.config/sandboxes/microsandbox/shell.yaml -- npm install
```

Each `msb run` starts a new sandbox, which carries over only the tools you installed before.
To reuse one, boot it with `msb create --name`, named `<agent>-<directory>` as **sbx** does, then use `msb exec` until it stops after 10 idle minutes:

```sh
msb create --conf ~/.config/sandboxes/microsandbox/claude.yaml --name claude-my-project
msb exec claude-my-project -- claude
```

To pull or push private **Docker** images, declare the [tokens](#secure-accesses) and their registries in `hosts`, then give their placeholders from within a sandbox to `docker login`:

```sh
printf '%s' "$REGISTRY_TOKEN" | docker login registry.example.com --username <user> --password-stdin
```
