# dotfiles

Dotfiles managed by [**chezmoi**](https://www.chezmoi.io/) for **Linux** (**WSL** included) and **Windows**.
The source state lives in `chezmoi/` (`.chezmoiroot`), and paths below are relative to it, except `symlinks/` at the repository root.

- Work from the source files and templates, and leave every **chezmoi** command to the user (`apply`, `diff`, `cat` and `execute-template` included).
- Report a render you didn't see as not verified.
- Keep a list that several templates render (tools, sandbox paths and hosts) in `.chezmoidata/`, so each template reads that one copy.
- Write JSON and JSON templates with a 4-space indent, YAML lists in block style (`[]` when empty), and home paths as `~/`.

## Documentation

The docs site lives in `docs/content/` at the repository root, and each of its sections holds one kind of content.

- The `getting-started/` pages cover the requirements, the install commands and the options chosen during the install.
- The `usage/` pages cover day-to-day use once the install is done.
- The `deep-dive/` pages detail the files, tools and services each option sets up.
- A change needing a manual step besides `chezmoi update` and `chezmoi init`, such as moving a file, gets a dated "Breaking changes" section in `usage/changelog.en.md`, the changelog.
- The install commands of `README.md` and `docs/content/getting-started/install.en.md` form a **pair**.
- Name the step that acts ("the install", "the apply"), never the docs or the repository ("this repository", "these pages", "the dotfiles", "the setup").
- Open a page on a tagline of its content, with no sentence introducing it.
- Leave the platform and the machine kind ("on **Linux**", "workstations and servers") to the options page, which states them for every option.

## Agent configuration

Each runtime of `agent_runtimes` (`.chezmoidata/tools.yaml`) gets the same setup through its own files, so an entry lands in every file of its **pair** in the same commit.

- A tool permission goes in `private_dot_claude/settings.partial.json` (`permissions`) and `dot_vscode-server/data/Machine/settings.copilot.partial.json` (`chat.tools.terminal.autoApprove`).
- A path or host an agent reaches goes in `.chezmoidata/sandbox.yaml`, which every sandbox renders.
- A host an agent fetches goes in `sandbox.network.fetch_domain`, one it authenticates on in `auth_domain` and one it downloads from in `dl_domain`.
- A host or token only some users need (*e.g.* an API key) goes in a preset of `sandbox.presets`, one auth method each, since **microsandbox** fails its launch on an unset token.
- Only `fetch_domain` feeds the URL permissions of the three modify scripts, so no partial lists a host.
- A host listed in `fetch_domain`, `auth_domain` or `dl_domain` is allowed, one in `deny_domain` or on a `deny_port` is blocked, and any other host asks.
- A token comes from [**gopass**](https://www.gopass.pw) (**Git**'s credential helper here), so a tool or sandbox reaches **gopass** instead of an exported variable.

Done when every file of the pair carries the entry.

## Paths across OSes

**Linux** and **Windows** render their own **chezmoi** data (**Linux** has no `.wsl`, **Windows** has no `.ai`),
so a template reads an OS's data only in that OS's branch, since the branch not taken is never evaluated.
Since neither **chezmoi** nor `.chezmoiremove` deletes an ignored target, a managed path leaves a machine through `.chezmoitemplates/deselected.tmpl`,
and an unmanaged one through `.chezmoiremove.tmpl`.

1. Pick the row that matches the path.

   | Path                                         | Example                                         | Add it to                           |
   | -------------------------------------------- | ----------------------------------------------- | ----------------------------------- |
   | Never managed by **chezmoi**                 | `.cache/uv` once `uv` is deselected             | `.chezmoiremove.tmpl`               |
   | Managed here, deleted once deselected        | `.kube` once `k8s` is deselected                | `.chezmoitemplates/deselected.tmpl` |
   | Managed on the other OS                      | `AppData` on **Linux**                          | `.chezmoitemplates/deselected.tmpl` |
   | Managed here, and a tool or the user owns it | `.claude` on **Windows** or a **Linux** desktop | `.chezmoiignore.tmpl`               |

2. Add it as a plain line under its option's condition, in the branch of the OS that reads that option.
3. Give a path that differs by OS its **pair**.
   - A **Windows**-only path also goes in the **Linux** branch of `deselected.tmpl`.
   - A **Linux** path that no option controls also goes in the **Windows** branch of `deselected.tmpl`.
   - A **Linux** path that an option controls needs nothing more, since **Windows** renders `deselected.tmpl` with every option deselected.
4. When the change deletes a managed source file, list its target in `.chezmoiremove.tmpl`, since **chezmoi** leaves the target in place.

Done when the path sits in exactly one row's file, plus its pair from step 3.

## Tools

Start from a sibling tool (*e.g.* `docker` or `podman`), and give the new one each item the sibling has.

- A CLI gets its lazy entry in `private_dot_config/mise/conf.d/20-tools.toml`, and its name in the `tools.mise` choices of `.chezmoidata/tools.yaml` when **chezmoi** configures it.
- A system package or desktop app goes in `home.nix.tmpl`, and a desktop app in `winget-sync.ps1` too.
- A CLI that prints its own **zsh** completion gets a line in `ZSH_COMPLETIONS` of `symlinks/.env.zsh`.
- Ask which config keys **chezmoi** owns (a plain file) and which stay the tool's (a `modify_` script), since the user decides per tool.
- Its paths go through "Paths across OSes", plus a stop or prune script when the tool leaves a process behind.
- A new prompt in `.chezmoi.yaml.tmpl` or a new bundle gets its row in `docs/content/getting-started/options.<lang>.md`, and a tool the user works with day to day gets its section in `docs/content/usage/`.
- Every consumer of an option it adds follows (*e.g.* `container.engine` feeds `dot_gitlab-ci-local`).

Done when the sibling has no item the new tool lacks.

## Environment variables

- A variable a [**mise**](https://mise.jdx.dev/) tool or an agent reads goes in `[env]` of `private_dot_config/mise/conf.d/10-settings.toml.tmpl`, keys alphabetical within each group.
- A variable the login shell needs before **mise** runs (`MISE_ENV`) goes in `symlinks/.profile`.
- The `symlinks/.env.zsh` file holds **zsh**'s own configuration only.

## Modify scripts

- A modify script includes the `.chezmoitemplates/scripts/<format>-merge.py` of its file's format, which sets only the keys it lists.
- A missing file gets the keys its `*-merge.py` sets.
- Pass only the keys its `*-merge.py` reads from `params`, since it defaults a missing list or map key to empty and ignores a key it doesn't read.
- Pass `indent` wherever the script reads it, as a number or string for JSON and INI, and as a mapping of **ruamel.yaml** `indent()` arguments for YAML.
- A YAML modify script passes `set` as YAML text (a partial or `toYaml`) to carry the partial's comments into a new file.
- Remove a scalar list item dropped from a YAML partial through `unset` as well, since the merge keeps the file's own scalar items.
- A file of many keys, its conditions included, goes in `<name>.partial.<ext>`, which `.chezmoiignore.tmpl` skips.

## Scripts

- Gate a script or file that only some options need through its path in `.chezmoiignore.tmpl`, so its body stays unconditional.
- Rerun a script when a file changes by hashing that file in a comment: `# mise config: {{ includeTemplate "…" . | sha256sum }}`.
- Stamp the date (`# date: {{ now | date "2006-01-02" }}`, as the **mise** tools script does) only on a script that must rerun daily for upstream drift.
- Embed a static fragment with `include`, and one that reads **chezmoi** data with `includeTemplate`.
