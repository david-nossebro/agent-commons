---
name: cf-cli
description: >
  Manage and administrate Cloudflare with the cf CLI. Use when installing or
  authenticating cf, administering accounts, zones, DNS, cache, and storage
  resources, or developing, building, and deploying Workers with cf dev,
  cf build, and cf deploy.
---

# CF CLI

Use this skill when the task runs through the Cloudflare CLI (`cf`, alias
`cloudflare`).

## Goal

- run the right `cf` command safely with minimal guessing
- keep auth, account, and zone selection explicit
- preview mutations before sending them
- parse JSON output reliably

## Use this / do not use this

Use this skill when the task is to:

- install, update, or sign in `cf`
- administrate the Cloudflare setup: accounts, zones, DNS, cache, and storage (D1, KV, R2)
- find the `cf` command for a Cloudflare task
- run `cf dev`, `cf build`, `cf deploy`, or related Workers commands

Do not use this skill when:

- the work happens in the Cloudflare dashboard and needs no CLI
- the task is a full bugfix workflow; use `debug-and-fix` and call `cf` only for commands
- the task is findings-only QA; use `web-qa-expert`

## Inputs and assumptions

Before acting, identify:

- whether `cf` is installed and signed in
- the target account and zone (ID or domain)
- whether the session is interactive (confirmation prompts work) or CI (they do not)
- for Workers tasks, the project directory and `cloudflare.config.ts` presence

## Workflow

1. **Check prerequisites.**
   - `cf --version` (needs Node.js 22.18 or later)
   - Install or update: `npm install --global cf`
   - If `cf` collides with another tool on `PATH`, use the `cloudflare` binary instead.
   - Confirm auth: `cf auth whoami`
   - Sign in: `cf auth login` (add `--no-browser` over SSH, `--force` to re-login)
   - In CI use `CLOUDFLARE_API_TOKEN` plus `CLOUDFLARE_ACCOUNT_ID`; never print token values.

2. **Find the command instead of guessing.**
   - `cf cli search "create D1 database"` (one quoted task, runs locally, returns up to 5 matches)
   - Then `cf <command> --help` for args and options
   - For generated API commands, `cf schema <group> <action>` shows method, path, params, and body fields.

3. **Preview mutations.**
   - Add `--dry-run` to print method, URL, and body without sending anything.
   - Select scope explicitly: `--zone example.com` (or `-z`), plus account via env, config, or saved project account.
   - Example: `cf dns records list --zone example.com --type A`

4. **Administrate accounts, zones, DNS, and resources.**
   - Accounts and auth scope: `cf auth list`, `cf auth create <name>`, `cf auth activate <name>`.
   - Set scope explicitly: `CLOUDFLARE_ACCOUNT_ID`, `CLOUDFLARE_ZONE_ID`, or `--zone example.com` (ID or domain).
   - Zones: `cf zones list`, `cf zones list --name example.com`.
   - DNS: `cf dns records list --zone example.com --type A`
   - Create: `cf dns records create --zone example.com --body '{"type":"A","name":"test","content":"192.0.2.1","proxied":true}'`
   - Lookup ID: `cf dns records list --zone example.com --name test.example.com | jq -r '.[0].id'`
   - Delete: `cf dns records delete <RECORD_ID> --zone example.com` (add `--force` only in non-interactive runs after reviewing `--help`).
   - Cache, D1, KV, R2, and security settings: `cf cli search "<task>"`, then `cf <product> --help` (for example `cf cache purge --help`).
   - For `--body` commands, get field shapes from `cf schema <group> <action>` or the API reference.

5. **Run and read output.**
   - stdout is JSON (pipe to `jq`), stderr holds messages and errors.
   - Lists return one page; check `--help` for `--page` and `--per-page`.
   - Verify the change by listing or filtering again, for example with `jq -r '.[0].id'`.

6. **For Workers projects.**
   - `cf dev` to develop, `cf build` to validate Build Output, `cf deploy` to build and deploy.
   - Common deploy options: `--dry-run`, `--message`, `--tag`, `--secrets-file`, `--mode`, `--worker`, `--prebuilt`.
   - Coming from Wrangler: keep Wrangler until migration, then `cf migrate`.

## Guardrails

- Never echo `CLOUDFLARE_API_TOKEN` or secrets; prefer env or `.env` files.
- Preview with `--dry-run` before create, update, or delete.
- Review `--help` before `--force`: skipped deletes exit 0 with `Aborted.` in non-interactive sessions, and on some commands `--force` also changes API behavior.
- Do not assume account or zone; set or confirm them when credentials span multiple accounts.

## Output expectations

When finishing, report:

- the exact `cf` commands run
- the account or zone used when relevant
- the parsed result or IDs created
- any preview-only steps versus applied changes

## Example triggers

- "administrate my Cloudflare setup with cf"
- "list my zones with cf"
- "create a DNS record with cf"
- "find the cf command to purge cache"
- "deploy this Worker with cf deploy"
- "check cf auth status"
