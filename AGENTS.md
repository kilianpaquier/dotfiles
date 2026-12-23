# dotfiles

Dotfiles managed by [**chezmoi**](https://www.chezmoi.io/) for **Linux** (**WSL** included) and **Windows**.
The source state is in `chezmoi/` (`.chezmoiroot`), and the paths below start from there, except `docs/` and `symlinks/`, at the repository root.

- Work from the source files and templates, and leave every **chezmoi** command to the user (`apply`, `diff`, `cat` and `execute-template` included).
- Report a render you haven't seen as not verified.
- Keep a list that several templates render (tools, sandbox paths and hosts) in `.chezmoidata/`, so that every template reads the same copy.
- Write JSON and JSON templates with a 4-space indent, YAML lists in block style (`[]` for an empty one), and home paths as `~/`.

## Documentation

The docs site is in `docs/content/`, and each of its sections holds one kind of content.

- Put the requirements, the install commands and the options chosen during the install in `getting-started/`.
- Put day-to-day use, once the install is done, in `usage/`.
- Put the details of the files, tools and services each option sets up in `deep-dive/`.
- Add a dated "Breaking changes" section to `usage/changelog.en.md` for a change that needs a manual step besides `chezmoi update` and `chezmoi init` (*e.g.* moving a file).
- Change the install commands of `README.md` and `docs/content/getting-started/install.en.md` together.
- Name the step that acts ("the install", "the apply"), never the docs or the repository ("this repository", "these pages", "the dotfiles", "the setup").
- Start a page with a tagline of its content, with no sentence that introduces it.
- Leave the platform and the machine kind ("on **Linux**", "workstations and servers") to the options page, which gives them for every option.

## Agent configuration

Each runtime of `agent_runtimes` (`.chezmoidata/tools.yaml`) has the same setup in its own files, so add an entry to all the files named below for it, in the same commit.

- Add a tool permission for **Claude Code** to `permissions` in `private_dot_claude/settings.partial.json`, together with the one for **Copilot**.
- Add a tool permission for **Copilot** to `chat.tools.terminal.autoApprove` in `dot_vscode-server/data/Machine/settings.copilot.partial.json`.
- Add a path or host an agent reaches to `.chezmoidata/sandbox.yaml`, which every sandbox renders.
- Add a host to `fetch_domain` for reading pages, `auth_domain` for signing in or `dl_domain` for downloads, all under `sandbox.network`.
- Put a host or token only some users need (*e.g.* an API key) in a preset of `sandbox.presets`, with one auth method each, since **microsandbox** fails to start on an unset token.
- Keep hosts out of the partials, since the modify scripts of **Claude Code**, **Copilot** and **VS Code** build their URL permissions from `fetch_domain` alone.
- Expect a host in `fetch_domain`, `auth_domain` or `dl_domain` to be allowed, one in `deny_domain` or on a `deny_port` to be blocked, and any other to ask.
- Give a tool or sandbox access to [**gopass**](https://www.gopass.pw) for its tokens, instead of an exported variable, since **gopass** is also the credential helper of **Git** here.

Done when every file named above for that kind of entry has it.

## Paths across OSes

**Linux** and **Windows** render their own **chezmoi** data (**Linux** has no `.wsl`, **Windows** has no `.ai`),
so read the data of an OS only in the branch of that OS, since the other branch is never evaluated.
Neither **chezmoi** nor `.chezmoiremove` deletes an ignored target, so a managed path leaves a machine through `.chezmoitemplates/deselected.tmpl`,
and an unmanaged one through `.chezmoiremove.tmpl`.

1. Pick the row that matches the path.

   | Path                                         | Example                                         | Add it to                           |
   | -------------------------------------------- | ----------------------------------------------- | ----------------------------------- |
   | Never managed by **chezmoi**                 | `.cache/uv` once `uv` is deselected             | `.chezmoiremove.tmpl`               |
   | Managed here, deleted once deselected        | `.kube` once `k8s` is deselected                | `.chezmoitemplates/deselected.tmpl` |
   | Managed on the other OS                      | `AppData` on **Linux**                          | `.chezmoitemplates/deselected.tmpl` |
   | Managed here, and a tool or the user owns it | `.claude` on **Windows** or a **Linux** desktop | `.chezmoiignore.tmpl`               |

2. Add the path as a plain line under the condition of its option, in the branch of the OS that reads the option.
3. Add a path that differs by OS to the branch of the other OS too, as its kind asks.
   - Add a **Windows**-only path to the **Linux** branch of `deselected.tmpl` too.
   - Add a **Linux** path that no option controls to the **Windows** branch of `deselected.tmpl` too.
   - Leave a **Linux** path that an option controls out of the **Windows** branch, since **Windows** renders `deselected.tmpl` with every option deselected.
4. List in `.chezmoiremove.tmpl` the target of a managed source file the change deletes, since **chezmoi** leaves the target in place.

Done when the path is in the file of exactly one row, and in the branch of the other OS that step 3 asks for.

## Tools

Start from a sibling tool (*e.g.* `docker` or `podman`), and give the new tool every item the sibling has.

- Add a CLI to `private_dot_config/mise/conf.d/20-tools.toml`, as a lazy entry, and to the `tools.mise` choices of `.chezmoidata/tools.yaml` if **chezmoi** configures it.
- Add a system package or a desktop app to `home.nix.tmpl`, and a desktop app to `winget-sync.ps1` too.
- Add a CLI that prints its own **zsh** completion to `ZSH_COMPLETIONS` in `symlinks/.env.zsh`.
- Ask the user, for each tool, which config keys **chezmoi** owns (a plain file) and which the tool keeps (a `modify_` script).
- Add the paths of a new tool as the "Paths across OSes" section says, and a stop or prune script for a tool that leaves a process running.
- Add a row to `docs/content/getting-started/options.<lang>.md` for a new prompt in `.chezmoi.yaml.tmpl` or a new bundle.
- Add a section to `docs/content/usage/` for a tool the user works with day to day.
- Update every file that reads an option the new tool adds or extends (*e.g.* `dot_gitlab-ci-local` reads `container.engine`).

Done when the new tool has every item of its sibling.

## Environment variables

- Put a variable that a [**mise**](https://mise.jdx.dev/) tool or an agent reads in `[env]` of `private_dot_config/mise/conf.d/10-settings.toml.tmpl`, with alphabetical keys in each group.
- Put a variable that the login shell needs before **mise** runs (`MISE_ENV`) in `symlinks/.profile`.
- Keep only the configuration of **zsh** itself in `symlinks/.env.zsh`.

## Modify scripts

- Include in a modify script the `.chezmoitemplates/scripts/<format>-merge.py` of its file's format, which sets only the keys it lists, even in a missing file.
- Pass in `params` only the keys the `*-merge.py` script reads, since it takes a missing list or map as empty and ignores any other key.
- Pass `indent` to a `*-merge.py` script that reads it, as a number or string for JSON and INI, and as a mapping of **ruamel.yaml** `indent()` arguments for YAML.
- Pass `set` as YAML text (a partial or `toYaml`) in a YAML modify script, to carry the comments of the partial into a new file.
- Add to `unset` a scalar list item you drop from a YAML partial, since the merge keeps the scalar items the file already has.
- Put many keys, with their conditions, in a `<name>.partial.<ext>` file, which `.chezmoiignore.tmpl` skips.

## Scripts

- Limit a script or file to the options that need it through its path in `.chezmoiignore.tmpl`, rather than with a condition around its body.
- Hash a file in a comment to run a script again after that file changes (`# mise config: {{ includeTemplate "..." . | sha256sum }}`).
- Write the date in a comment (`# date: {{ now | date "2006-01-02" }}`) only for a script that must run again every day to follow upstream changes, such as the **mise** tools one.
- Embed a static fragment with `include`, and a fragment that reads **chezmoi** data with `includeTemplate`.
