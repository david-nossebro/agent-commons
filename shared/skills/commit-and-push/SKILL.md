---
name: commit-and-push
description: >
  Create a git commit using the commit skill and then push the current branch to
  its remote. Use when the user wants the current work committed and pushed in
  one step, such as "commit and push" or "commit and send this up".
---

# Commit and Push

Create the current work as one commit, then push the branch. This is a thin
wrapper around the `commit` skill plus a safe push.

## Use this / do not use this

- Use this skill when the user wants the work committed and pushed.
- Use `commit` when the user wants a commit only, with no push.
- Use `rebase` when the branch needs syncing or its history rewritten first.

## Workflow

1. Create the commit by following the `commit` skill.
   - If it stops, there is no commit to push; stop and explain why.
2. Determine the current branch and whether it has an upstream.
3. Push the branch.
   - If it has an upstream, use `git push`.
   - If it does not, set it with `git push -u <remote> <branch>`.
4. If the push is rejected, report the state and stop. Do not force-push unless
   the user explicitly asks.

## Guardrails

- Never force-push as part of a normal commit-and-push.
- Do not commit or push when the working tree has no changes.

## Output expectations

When finishing, report:

- the final commit header
- the branch and remote that were pushed
- whether an upstream was newly set
