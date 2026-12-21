#!/bin/sh

set -eu

# chezmoi has no attribute to restrict an existing target without creating it, so only existing paths are touched.

for dir in \
  "$HOME" \
  "$HOME/.agents" \
  "$HOME/.aws" \
  "$HOME/.azure" \
  "$HOME/.cargo" \
  "$HOME/.docker" \
  "$HOME/.gradle" \
  "$HOME/.local/share" \
  "$HOME/.local/share/gopass" \
  "$HOME/.local/share/keyrings" \
  "$HOME/.local/state" \
  "$HOME/.m2" \
  "$HOME/.mempalace" \
  "$HOME/.npm" \
  "$HOME/.oci" \
  "$HOME/.password-store" \
  "$HOME/.pki" \
  "$HOME/.pulumi" \
  "$HOME/.terraform.d"; do
  [ ! -d "$dir" ] || chmod 700 "$dir"
done

for file in \
  "$HOME/.bash_history" \
  "$HOME/.cargo/credentials.toml" \
  "$HOME/.claude.json" \
  "$HOME/.docker/config.json" \
  "$HOME/.git-credentials" \
  "$HOME/.lesshst" \
  "$HOME/.m2/settings.xml" \
  "$HOME/.my.cnf" \
  "$HOME/.mysql_history" \
  "$HOME/.netrc" \
  "$HOME/.node_repl_history" \
  "$HOME/.npmrc" \
  "$HOME/.pgpass" \
  "$HOME/.psql_history" \
  "$HOME/.pulumi/credentials.json" \
  "$HOME/.pypirc" \
  "$HOME/.python_history" \
  "$HOME/.terraform.d/credentials.tfrc.json" \
  "$HOME/.vault-token" \
  "$HOME/.zsh_history"; do
  [ ! -f "$file" ] || chmod 600 "$file"
done
