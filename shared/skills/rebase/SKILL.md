---
name: rebase
description: >
  Rebase the current branch onto origin/main by default with a systematic,
  safety-first workflow. Use when the user wants to sync a feature branch with
  the latest base branch, resolve rebase conflicts carefully, and update the
  remote safely after history is rewritten.
---

# Rebase

Use this skill for a clean, deliberate rebase workflow on the current branch.

## Goal

- rebase a non-shared branch onto the right base branch
- default to `origin/main` when the user does not specify a target
- handle conflicts without guessing
- verify the rebased branch before treating it as done
- push rewritten history safely when a remote update is needed

## Use this / do not use this

Use this skill when the task is to:

- rebase the current feature branch onto a newer base
- sync work with `origin/main` without creating a merge commit
- resolve conflicts during a rebase and finish the branch cleanly
- clean up a branch before a PR update or before continuing feature work

Do not use this skill when:

- the task is only to create a commit; use `commit` instead
- the task is general git support across many operations rather than one rebase
- the current branch is a shared branch such as `main`, `master`, or `dev`
- the user explicitly wants a merge-based workflow instead of rebasing

## Inputs and assumptions

Before acting, identify:

- the current branch
- the target base branch; default to `origin/main`
- whether the branch has already been pushed and will need a safe force-push
- the repo's relevant verification commands when they exist

Operate on the current branch unless the user explicitly asks for something
else.

## Workflow

1. **Inspect the branch and target.**
   - Determine the current branch.
   - If the user did not name a target, use `origin/main`.
   - If the current branch is `main`, `master`, or `dev`, stop and refuse to
     rewrite it.
2. **Run preflight safety checks.**
   - Confirm the working tree is clean before rebasing.
   - Fetch the latest remote state before using `origin/main`.
   - If a rebase, merge, cherry-pick, or similar operation is already in
     progress, stop and surface that state instead of stacking another rewrite on
     top.
3. **Choose the simplest correct rebase.**
   - Use a standard rebase for normal feature-branch syncing.
   - If merge commits on the branch matter, decide whether they must be
     preserved before using `--rebase-merges`.
   - Do not add interactive-editing steps unless the user asked to rewrite,
     squash, split, or reorder commits.
4. **Run the rebase.**
   - Rebase the current branch onto the chosen target.
   - Prefer the narrowest command that matches the user's intent.
5. **Handle conflicts deliberately.**
   - Inspect the conflicted files and understand the real intent on both sides.
   - Prefer minimal resolutions that preserve intended feature behavior while
     keeping valid upstream changes.
   - If the correct resolution is unclear, ask a targeted question instead of
     inventing behavior.
   - Stage resolved files and continue the rebase until it completes, or abort if
     continuing would be unsafe.
6. **Verify the rebased branch.**
   - Review the rewritten commit range.
   - Run the relevant existing checks for the repo when they exist.
   - Confirm there is no remaining rebase state and the branch is ready to use.
7. **Push safely when needed.**
   - If the branch was already pushed, use `git push --force-with-lease`.
   - Never use plain `--force`.
   - Never force-push shared branches like `main`, `master`, or `dev`.

## Guardrails

- Never rewrite shared branches like `main`, `master`, or `dev`.
- Never start a rebase on a dirty working tree unless the user explicitly wants
  a stash-based flow.
- Never guess through conflicts; ask when intent is ambiguous.
- Prefer `git rebase --abort` over destructive recovery commands.
- Keep the workflow focused on rebasing the current branch, not on branching,
  release management, or unrelated history surgery.

## Output expectations

When finishing, report:

- which branch was rebased
- which target branch was used
- whether conflicts happened and how they were resolved
- whether verification ran
- whether a safe force-push was required

## Example triggers

- "rebase my branch"
- "rebase this onto main"
- "sync this branch with origin/main"
- "help me resolve this rebase conflict"
- "rebase the current branch and push it safely"
