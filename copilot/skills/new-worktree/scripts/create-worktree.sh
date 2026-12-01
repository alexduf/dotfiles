#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "Usage: create-worktree.sh <branch-name>" >&2
  exit 2
fi

branch=$1

if ! git check-ref-format --branch "$branch" >/dev/null; then
  echo "Invalid branch name: $branch" >&2
  exit 2
fi

repo_root=$(git rev-parse --show-toplevel)

if ! git -C "$repo_root" remote get-url https-origin >/dev/null 2>&1; then
  echo "Git remote 'https-origin' is missing." >&2
  exit 1
fi

git -C "$repo_root" fetch https-origin main

if git -C "$repo_root" show-ref --verify --quiet "refs/heads/$branch"; then
  echo "Local branch already exists: $branch" >&2
  exit 1
fi

repo_name=$(basename "$repo_root")
path_branch=${branch//\//-}
worktree_path="$(dirname "$repo_root")/${repo_name}-${path_branch}"

if [[ -e "$worktree_path" ]]; then
  echo "Worktree path already exists: $worktree_path" >&2
  exit 1
fi

git -C "$repo_root" worktree add -b "$branch" "$worktree_path" https-origin/main
printf 'Created worktree %s on branch %s\n' "$worktree_path" "$branch"
