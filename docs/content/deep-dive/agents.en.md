---
description: Agent components, process limits and sandboxes.
title: Agents
weight: 50
---

Every agent chosen during the install, among [**Claude Code**](https://github.com/anthropics/claude-code),
[**Copilot**](https://github.com/github/copilot-cli), [**OpenCode**](https://github.com/anomalyco/opencode)
and [**Pi**](https://github.com/earendil-works/pi), comes with the components below and runs under process limits on your machine,
though starting it through a sandbox also shields your files and the network from it.

## Components

| Component              | Kind               | Source                                                                                                            | When                                         |
| ---------------------- | ------------------ | ----------------------------------------------------------------------------------------------------------------- | -------------------------------------------- |
| `code-simplifier`      | Agents, skills     | [one-for-all](https://github.com/kilianpaquier/ai-integration/tree/HEAD/plugins/code-simplifier)                  | Always                                       |
| `devkit`               | Agents, skills     | [reins](https://github.com/kilianpaquier/reins/tree/HEAD/plugins/devkit)                                          | Always                                       |
| `exam-drill`           | Skills             | [reins](https://github.com/kilianpaquier/reins/tree/HEAD/plugins/exam-drill)                                      | Always                                       |
| `schema-converter`     | Skills             | [reins](https://github.com/kilianpaquier/reins/tree/HEAD/plugins/schema-converter)                                | Always                                       |
| `diagnosing-bugs`      | Skills             | [mattpocock/skills](https://github.com/mattpocock/skills/tree/HEAD/skills/engineering/diagnosing-bugs)            | Always                                       |
| `grill-me`             | Skills             | [mattpocock/skills](https://github.com/mattpocock/skills/tree/HEAD/skills/productivity/grill-me)                  | Always                                       |
| `grilling`             | Skills             | [mattpocock/skills](https://github.com/mattpocock/skills/tree/HEAD/skills/productivity/grilling)                  | Always                                       |
| `writing-for-agents`   | Skills             | [mattpocock/skills](https://github.com/mattpocock/skills/tree/HEAD/skills/productivity/writing-for-agents)        | Always                                       |
| `find-skills`          | Skills             | [vercel-labs/skills](https://github.com/vercel-labs/skills/tree/HEAD/skills/find-skills)                          | Always                                       |
| `herdr`                | Hooks              | [herdr](https://github.com/herdrdev/herdr)                                                                        | Always                                       |
| `cave-talk`            | Hooks, skills      | [one-for-all](https://github.com/kilianpaquier/ai-integration/tree/HEAD/plugins/cave-talk)                        | `cave-talk` in `ai.plugins`                  |
| `feature-dev`          | Agents, skills     | [one-for-all](https://github.com/kilianpaquier/ai-integration/tree/HEAD/plugins/feature-dev)                      | `feature-dev` in `ai.plugins`                |
| `humanizer`            | Skills             | [humanizer](https://github.com/blader/humanizer)                                                                  | `humanizer` in `ai.plugins`                  |
| `ponytail`             | Hooks, skills      | [ponytail](https://github.com/DietrichGebert/ponytail)                                                            | `ponytail` in `ai.plugins`                   |
| `rules`                | Instructions       | [reins](https://github.com/kilianpaquier/reins/tree/HEAD/plugins/rules/.apm/instructions)                         | `reins-rules` in `ai.plugins`                |
| `codegraph`            | Hooks, MCP, skills | [one-for-all](https://github.com/kilianpaquier/ai-integration/tree/HEAD/plugins/codegraph)                        | `codegraph` in `tools.mise`                  |
| `context7`             | Hooks, MCP, skills | [one-for-all](https://github.com/kilianpaquier/ai-integration/tree/HEAD/plugins/context7)                         | `context7` in `tools.mise`                   |
| `dcg`                  | Hooks              | [one-for-all](https://github.com/kilianpaquier/ai-integration/tree/HEAD/plugins/dcg)                              | `destructive-command-guard` in `tools.mise`  |
| `mempalace`            | Hooks, MCP, skills | [mempalace](https://github.com/mempalace/mempalace/tree/HEAD/.claude-plugin)                                      | `mempalace` in `tools.mise`                  |
| `go`                   | Skills             | [go-skills](https://github.com/spf13/go-skills/tree/HEAD/go)                                                      | `go` in `tools.mise`                         |
| `k8s-debug`            | Skills             | [cc-devops-skills](https://github.com/akin-ozer/cc-devops-skills/tree/HEAD/devops-skills-plugin/skills/k8s-debug) | `k8s` in `tools.mise`                        |
| `agent-browser`        | Skills             | [agent-browser](https://github.com/vercel-labs/agent-browser/tree/HEAD/skills/agent-browser)                      | `agent-browser` in `tools.mise`              |
| `rtk`                  | Hooks              | [rtk](https://github.com/rtk-ai/rtk)                                                                              | `rtk` in `tools.mise`                        |
| `docker-skills`        | Skills             | [docker/skills](https://github.com/docker/skills)                                                                 | At least one runtime in `container.runtimes` |
| `bash-language-server` | LSP                | [bash-language-server](https://github.com/bash-lsp/bash-language-server)                                          | `shell` in `tools.mise`                      |
| `gopls`                | LSP                | [golang/tools](https://github.com/golang/tools/tree/HEAD/gopls)                                                   | `go` in `tools.mise`                         |
| `jdtls`                | LSP                | [eclipse.jdt.ls](https://github.com/eclipse-jdtls/eclipse.jdt.ls)                                                 | `java` in `tools.mise`                       |
| `kotlin-lsp`           | LSP                | [kotlin-lsp](https://github.com/Kotlin/kotlin-lsp)                                                                | `kotlin` in `tools.mise`                     |
| `terraform-ls`         | LSP                | [terraform-ls](https://github.com/hashicorp/terraform-ls)                                                         | `terraform` in `tools.mise`                  |
| `tofu-ls`              | LSP                | [tofu-ls](https://github.com/opentofu/tofu-ls)                                                                    | `opentofu` in `tools.mise`                   |

> [!warning]
> **OpenCode** and **Pi** support only part of these components, because their plugins must be written in **TypeScript** or **JavaScript**,
> which most of the sources above don't ship.

## Process limits

By default, every agent and [kernel shared sandbox](#kernel-shared-level) starts in a **systemd** scope under the limited `app.slice`,
which stops a runaway command from taking more than 70% of your memory or 8192 processes.

## Sandboxing

An agent runs in a sandbox only when you [start it through one](/usage/sandboxes),
in which case it either shares the kernel of your machine or boots its own, depending on the sandbox you pick.

| Sandbox                                                             | Level           |
| ------------------------------------------------------------------- | --------------- |
| [**srt**](https://github.com/anthropics/sandbox-runtime)            | Kernel shared   |
| [**sbx**](https://docs.docker.com/ai/sandboxes/)                    | Kernel isolated |
| [**microsandbox**](https://github.com/superradcompany/microsandbox) | Kernel isolated |

In every sandbox, [**destructive-command-guard**](https://github.com/Dicklesworthstone/destructive_command_guard) makes **Claude Code**
and **Copilot** ask before a remote change, such as a push, and blocks the most destructive local commands, such as `git reset --hard`.

### Kernel shared level

**Sandbox Runtime (srt)** runs the agent on your machine, where it writes only to the current project, `~/workspaces` and its session files.
It can't change its own configuration, install a tool or reach a host you [haven't allowed](/usage/sandboxes#secure-accesses).

Prefer a provider key over a saved login, because the agent then sees only a placeholder instead of the real key,
whereas a saved **OpenCode** login stays readable since **OpenCode** can't start without its database.

### Kernel isolated level

The **sbx** and **microsandbox** sandboxes boot the agent's microVM from a base OCI image that a [container runtime](/deep-dive/containers) builds,
loaded additionally into **Docker** for **sbx** since it hardcodes its usage.

Regarding host mounts, some tools like **agentsview** or **MemPalace** are disabled in **mise**,
and each agent's harness is mounted depending on the running agent (except `shell`, which doesn't mount any harness).

| Host setting            | **sbx**                                             | **microsandbox**                                                                    |
| ----------------------- | --------------------------------------------------- | ----------------------------------------------------------------------------------- |
| Certificate authorities | Those of your distribution's directory, at each run | Every one your machine trusts                                                       |
| **Docker** proxy        | Your proxy, which the **sbx** daemon forwards to    | The proxy of your [**mise**](https://mise.jdx.dev/) configuration, updated on apply |

Your distribution's directory is one of:

- Debian and Ubuntu: `/usr/local/share/ca-certificates`
- Fedora and RHEL: `/etc/pki/ca-trust/source/anchors`
- Arch: `/etc/ca-certificates/trust-source/anchors`
