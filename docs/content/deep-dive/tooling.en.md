---
description: Applications and mise tools, by machine kind.
title: Tooling
weight: 30
---

## Desktop applications

{{< tabs >}}
{{< tab name="Linux" >}}

Applications come from [**home-manager**](https://nix-community.github.io/home-manager/), which adds or removes them at the next apply after an option change.

With the `home` profile, the apply also asks for `sudo` to install the smart card service of your distribution,
as it does on any graphical session whose GPU drivers aren't linked yet.

| Application                                                                  | When                  |
| ---------------------------------------------------------------------------- | --------------------- |
| **Spotify**                                                                  | Always                |
| **LibreOffice**                                                              | Always                |
| **VS Code**                                                                  | `vscode` in `ide`     |
| **Zed**                                                                      | `zed` in `ide`        |
| **Brave**, **Discord**, **NetBird**, **Nextcloud**, **Yubico Authenticator** | `home` profile        |
| **Firefox**                                                                  | `soprasteria` profile |

{{< /tab >}}
{{< tab name="Windows" >}}

Applications come from [**winget**](https://learn.microsoft.com/windows/package-manager/winget/), which adds or removes them after an option change
and upgrades them on the first apply of each day.

| Application                                                                                   | When                    |
| --------------------------------------------------------------------------------------------- | ----------------------- |
| **Spotify**                                                                                   | Always                  |
| **Git**, **7-Zip**                                                                            | Always                  |
| **VS Code**                                                                                   | `vscode` in `ide`       |
| **Zed**                                                                                       | `zed` in `ide`          |
| **IntelliJ IDEA Ultimate**                                                                    | `intellij` in `ide`     |
| **Brave**, **Discord**, **NetBird**, **Nextcloud**, **Yubico Authenticator**                  | `home` profile          |
| **LibreOffice**, **Filen**, **VeraCrypt**                                                     | `home` profile          |
| **.NET** Desktop Runtime 8 and 10, **YubiKey Manager** CLI, **YubiKey** smart card minidriver | `home` profile          |
| **CPU-Z**, **OCCT**, **HWiNFO**, **MSI Afterburner**, **RTSS**                                | `gaming` option         |
| **Steam**, **Ubisoft Connect**                                                                | `gaming` option         |
| **Firefox**                                                                                   | `soprasteria` profile   |
| **Obsidian**                                                                                  | `soprasteria` profile   |
| **Excel**, **OneDrive**, **OneNote**, **Outlook**, **PowerPoint**, **Teams**, **Word**        | Picked in `office.apps` |
| **WSL**                                                                                       | `wsl`                   |

> [!note]
> - Unlike the other applications, **WSL** comes from `wsl --install` and `wsl --update` instead of **winget**.
> - The apps in `office.apps`, except **OneDrive** and **Teams**, come from the **Office** install matching `office.license`, which updates itself instead of **winget**.

{{< /tab >}}
{{< /tabs >}}

## Mise

Every tool below installs on first use on any machine, and its [**mise**](https://mise.jdx.dev) bundle adds the extras that configure it,
such as agent plugins, default configurations or language servers.

| Bundle                      | Tools                                                                                                                        | Extras                                      |
| --------------------------- | ---------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------- |
| None, always on             | **age**, **apm**, **cosign**, **herdr**, **Node.js** 24, **sops**, **usage**, [agent runtimes](/deep-dive/agents), sandboxes | -                                           |
| `agentsview`                | **agentsview**                                                                                                               | Sessions service                            |
| `bun`                       | **Bun**                                                                                                                      | -                                           |
| `codegraph`                 | **codegraph**                                                                                                                | Agent plugin, settings                      |
| `context7`                  | **Context7** CLI and MCP server                                                                                              | Agent plugin                                |
| `destructive-command-guard` | **destructive-command-guard**                                                                                                | Agent plugin, rules                         |
| `gh`                        | **gh**                                                                                                                       | Settings, no telemetry                      |
| `gitlab-ci-local`           | **gitlab-ci-local**                                                                                                          | Settings for `container.engine`             |
| `glab`                      | **glab**                                                                                                                     | Settings, no telemetry                      |
| `go`                        | **Go**, **golangci-lint**                                                                                                    | Agent skills, language server, no telemetry |
| `hugo`                      | **Hugo** extended, **Dart Sass**                                                                                             | -                                           |
| `incus`                     | **Incus** client                                                                                                             | -                                           |
| `java`                      | **Java** LTS, **Maven**, **jdtls**                                                                                           | Language server                             |
| `just`                      | **just**                                                                                                                     | -                                           |
| `k8s`                       | **kubectl**, **Helm**, **helmfile**, **chart-testing**, **krew**, **Kustomize**                                              | `~/.kube` directory                         |
| `kotlin`                    | **Kotlin**, **kotlin-lsp**                                                                                                   | Language server                             |
| `mempalace`                 | **MemPalace**                                                                                                                | Agent plugin                                |
| `opentofu`                  | **OpenTofu**, **TFLint**, **tofu-ls**                                                                                        | Language server, provider cache             |
| `playwright`                | **Playwright** CLI                                                                                                           | Agent skill                                 |
| `pre-commit`                | **pre-commit**                                                                                                               | -                                           |
| `pulumi`                    | **Pulumi**                                                                                                                   | -                                           |
| `rtk`                       | **rtk**                                                                                                                      | Hooks in every agent runtime                |
| `shell`                     | **bash-language-server**, **ShellCheck**, **shfmt**                                                                          | Language server                             |
| `terraform`                 | **Terraform**, **TFLint**, **terraform-ls**                                                                                  | Language server, provider cache             |
| `uv`                        | **uv**                                                                                                                       | -                                           |

## Your own tools

You can add them in two ways:

- With **mise**, through `mise use`, an `[env]` section or the [secrets file](/usage/credentials#secrets-file),
  as its [configuration docs](https://mise.jdx.dev/configuration.html) describe.
- With **Nix**, through `~/.config/chezmoi/home.local.nix`, for more packages, environment variables or services,
  as the [**home-manager** options](https://nix-community.github.io/home-manager/options.xhtml) describe.
