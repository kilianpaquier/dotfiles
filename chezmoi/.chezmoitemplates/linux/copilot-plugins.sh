# shellcheck shell=sh

copilot plugin marketplace update

installed=" $(copilot plugin list --json | jq -r '.[] | .name + "@" + .marketplace' | tr '\n' ' ')"
for plugin in $(jq -r '.enabledPlugins | keys[]' "$HOME/.copilot/settings.json"); do
  case "$installed" in *" $plugin "*) continue ;; esac
  copilot plugin install "$plugin" || true
done

# shellcheck disable=SC2154
# $disabled comes from the parent script and stays unquoted to split it into plugin ids.
for plugin in $disabled; do
  case "$installed" in *" $plugin "*) copilot plugin uninstall "$plugin" || true ;; esac
done
copilot plugin update --all
