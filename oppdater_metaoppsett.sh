#!/usr/bin/env sh

set -eu

cd "$(dirname "$0")"

repos=$(gh api /orgs/navikt/teams/datafolk/repos --paginate)
meta=$(printf '%s\n' "$repos" \
  | jq --slurp --sort-keys '{projects: ([.[][] | select(.permissions.admin == true and .archived == false and .name != "datafolk-meta") | {(.name): .ssh_url}] | add // {})}')
printf '%s\n' "$meta" > .meta.yaml

{
  if [ -f .gitignore_base ]; then
    cat .gitignore_base
  fi
  jq -r '.projects | keys[] | "/" + .' .meta.yaml
} > .gitignore
