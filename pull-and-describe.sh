#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STATE_FILE="$ROOT_DIR/.pull-state"
repos=$(jq -r '.projects | keys[]' "$ROOT_DIR/.meta.yaml")
new_state=$(mktemp "$ROOT_DIR/.pull-state.XXXXXX")
trap 'rm -f "$new_state"' EXIT

just --justfile "$ROOT_DIR/justfile" pull-quiet

new_commits_found=false
while IFS= read -r name; do
    [ -n "$name" ] || continue
    repo="$ROOT_DIR/$name"
    if [ ! -e "$repo/.git" ]; then
        printf 'Repoet %s er ikke klonet; hopper over commit-oversikten.\n' "$name" >&2
        continue
    fi

    new_sha=$(git -C "$repo" rev-parse HEAD)
    old_sha=""
    if [ -f "$STATE_FILE" ]; then
        old_sha=$(awk -F '=' -v name="$name" '$1 == name { print $2 }' "$STATE_FILE")
    fi

    if [ -z "$old_sha" ]; then
        printf '\n%s (første gang, siste ti commits)\n' "$name"
        git -C "$repo" --no-pager log --oneline -10
        new_commits_found=true
    elif [ "$old_sha" != "$new_sha" ]; then
        printf '\n%s\n' "$name"
        git -C "$repo" --no-pager log --oneline "$old_sha..$new_sha"
        new_commits_found=true
    fi

    printf '%s=%s\n' "$name" "$new_sha" >> "$new_state"
done <<< "$repos"

if ! "$new_commits_found"; then
    printf 'Ingen nye commits siden sist.\n'
fi

mv "$new_state" "$STATE_FILE"
