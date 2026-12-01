---
name: new-worktree
description: Create a Git worktree on a new branch from the latest https-origin/main. Use when asked to make a fresh worktree.
disable-model-invocation: true
---

Create a worktree for the branch name in `$ARGUMENTS`.

Reject the request unless exactly one branch name is provided. Then run the
`scripts/create-worktree.sh` script adjacent to this file, passing that branch
name as its only argument. Report the script's output to the user and do not
retry a failure with different Git commands.
