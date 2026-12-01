---
name: new-worktree
description: Create a Git worktree on a new branch from the latest https-origin/main. Use when asked to make a fresh worktree.
disable-model-invocation: true
---

Create a worktree for the branch name in `$ARGUMENTS`.

Reject the request unless exactly one branch name is provided. Use Git commands
directly so they can be adapted to the repository's current state.

Use the remote named `https-origin`, and fetch its latest `main` before creating
the branch. Create the worktree from the fetched `https-origin/main` so the new
branch always starts from the latest remote main.

Use a sibling directory with a name based on the current worktree:
`main-feature-name`. Keep the `main` prefix as the shared base-name convention,
then convert the requested branch name to a short descriptive suffix, replacing
slashes with hyphens. For example, branch `feature/add-listener` belongs at
`main-feature-add-listener`.

Check for an existing branch or worktree path before creation. If either exists,
stop and report the conflict rather than overwriting it. Adapt commands when
needed for repository-specific state, including linked worktrees, local
changes, and remote configuration. Report the resulting path and branch after
creation.
