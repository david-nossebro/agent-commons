---
name: commit
description: >
  Analyze current session context and changed files, stage all changes, and
  create a git commit with a best-practice message. Use when the user wants to
  commit the current work. This skill is intentionally narrow and should trigger
  only for explicit commit requests.
---

# Commit Current Work

Use this skill only when the user explicitly wants the current work committed.
It is a utility skill, not a general git workflow skill.

## Boundaries

- Use this skill for staging and creating one commit.
- Do not use it for branching, rebasing, merge resolution, or release workflows.
- If the work clearly contains unrelated changes, stop and ask whether to split
  the commit instead of forcing a misleading combined message.

## Goal

Create a single, high-quality git commit for the current work by combining:

- the current conversation and session history when available
- the repository's changed files and diffs
- best-practice commit message conventions

## Required behavior

- Always review the current conversation first.
- If the environment exposes session history or session artifacts, use them to
  understand what was done.
- Always inspect git status and the changed files before writing the message.
- Always stage all changes with `git add -A`.
- Always create the commit unless a real blocker prevents it.

## Workflow

### 1. Understand the work

1. Review the current conversation.
2. If session history is available, use it to reconstruct the main changes,
   decisions, and intent.
3. Inspect the repository state with git tools:
   - `git status --short`
   - changed file list
   - relevant diffs when the file names alone are not enough
4. If there is no git repository, stop and explain that you cannot create a
   commit there.
5. If there are no changes to commit, stop and say so plainly.

### 2. Choose the message

Use Conventional Commits as the default format:

```text
<type>(<scope>): <subject>

[optional body]

[optional footer(s)]
```

Use these types when they fit:

- `feat` - new feature
- `fix` - bug fix
- `chore` - tooling, maintenance, build, or housekeeping
- `docs` - documentation-only change
- `refactor` - internal restructuring without feature or bug fix
- `test` - test-only changes
- `ci` - CI or automation changes
- `perf` - performance improvement
- `style` - formatting-only change
- `revert` - revert of an earlier commit

Subject rules:

- keep it at 72 characters or fewer
- use imperative mood
- start lowercase unless a proper noun forces otherwise
- do not end with a period
- describe what changed, not that work happened

Scope rules:

- optional
- lowercase kebab-case
- use it only when it makes the summary clearer

Add a body when the why matters, when the change is not obvious from the
subject, or when multiple tightly related updates belong in the same commit.

If the work mixes unrelated concerns and a single accurate commit message would
be misleading, ask the user whether to proceed with one combined commit or split
the work first.

### 3. Stage and commit

1. Stage everything with `git add -A`.
2. Double-check the staged content is consistent with the commit message.
3. Create the commit with the final message.

### 4. Report the result

After committing, report:

- the final commit header
- the high-level change it captures
- any caveat only if something unusual happened

## Example messages

```text
feat(auth): add google oauth sign-in
fix(api): handle null payment provider responses
chore(agent-commons): rename commit skill to commit
refactor(db): extract query builder helpers
```
