# shellcheck shell=sh

# extraKnownMarketplaces only get cloned by an interactive session, the plugin CLI ignores them.
known=" $(claude plugin marketplace list --json | jq -r '.[].name' | tr '\n' ' ')"
jq -r '.extraKnownMarketplaces | to_entries[] | .key + " " + (.value.source | [.repo, .ref // empty] | join("@"))' "$HOME/.claude/settings.json" | while read -r name repo; do
  case "$known" in *" $name "*) continue ;; esac
  claude plugin marketplace add "$repo" || true
done
claude plugin marketplace update || true

installed=" $(claude plugin list --json | jq -r '.[].id' | tr '\n' ' ')"
for plugin in $(jq -r '.enabledPlugins | keys[]' "$HOME/.claude/settings.json"); do
  case "$installed" in *" $plugin "*) continue ;; esac
  claude plugin install "$plugin" || true
done

# shellcheck disable=SC2154
# $disabled comes from the parent script and stays unquoted to split it into plugin ids.
for plugin in $disabled; do
  case "$installed" in *" $plugin "*) claude plugin uninstall "$plugin" || true ;; esac
done
claude plugin list --json | jq -r '.[] | select(.id | endswith("@builtin") or endswith("@skills-dir") | not) | .id' | xargs -r -n1 claude plugin update -y
