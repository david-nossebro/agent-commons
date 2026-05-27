---
name: playwright-cli
description: >
  Automate browsers and inspect web apps with the Playwright CLI. Use when you
  need direct browser control, screenshots, console or network evidence, or
  lightweight flow validation in a real browser. Do not use it for a full bugfix
  workflow or findings-only QA when a more specific skill fits.
---

# Playwright CLI

Use this skill when the task requires a real browser: debugging a web app,
verifying UI behavior, automating interactions, capturing visual evidence,
or testing flows end-to-end.

## Use this / do not use this

Use this skill when the job is browser control itself:

- open pages and interact with them
- inspect console, network, DOM, storage, or screenshots
- capture evidence from a real browser
- run a focused user flow without turning it into a full QA pass

Do not use this skill when the task is really:

- `debug-and-fix` - reproduce, test, fix, and verify a real bug
- `web-qa-expert` - run a black-box QA pass and return findings only
- pure API testing without a browser

Treat this skill as the tool layer. It powers neighboring skills, but it does
not replace their broader workflows.

## Goal

Control a browser efficiently through concise CLI commands. Prefer
`playwright-cli` over heavier browser-MCP integrations when you need:

- quick navigation and interaction
- screenshots or PDFs for verification
- console/network inspection
- session persistence or cookie/localStorage manipulation
- lightweight end-to-end flow validation

## Prerequisites

```bash
# Check if installed
playwright-cli --version

# If missing, install globally
npm install -g @playwright/cli@latest

# Or use npx when available locally
npx --no-install playwright-cli --version
```

Use `npx playwright-cli ...` in all commands if no global binary exists.

## Core workflow

Follow this pattern for most browser tasks:

```bash
# 1. Open browser (optionally navigate immediately)
playwright-cli open https://example.com

# 2. Capture snapshot to discover element refs
playwright-cli snapshot

# 3. Interact using refs from the snapshot
playwright-cli click e15
playwright-cli fill e22 "some text"
playwright-cli press Enter

# 4. Inspect or capture evidence
playwright-cli console
playwright-cli screenshot --filename=result.png

# 5. Close when done
playwright-cli close
```

## Command reference

### Session lifecycle

```bash
playwright-cli open [url]                 # start browser, optionally navigate
playwright-cli open --headed              # visible browser window
playwright-cli open --persistent          # save profile to disk
playwright-cli open --browser=firefox     # chromium | firefox | webkit | msedge
playwright-cli close                      # close browser
playwright-cli list                       # list active sessions
playwright-cli close-all                  # close all sessions
playwright-cli kill-all                   # force-kill all browser processes
```

Use `-s=name` prefix to target a specific session:
```bash
playwright-cli -s=auth open --persistent
playwright-cli -s=auth goto https://app.example.com
playwright-cli -s=auth close
```

### Navigation

```bash
playwright-cli goto <url>
playwright-cli go-back
playwright-cli go-forward
playwright-cli reload
playwright-cli resize <w> <h>
```

### Element interaction

Always snapshot first to get element refs (`e1`, `e2`, ...).

```bash
playwright-cli snapshot                   # full page snapshot
playwright-cli snapshot e5                # single element snapshot
playwright-cli snapshot --depth=4         # limit depth for large pages
playwright-cli snapshot --filename=state.yml

playwright-cli click e3
playwright-cli dblclick e7
playwright-cli fill e5 "text"             # fill input
playwright-cli fill e5 "text" --submit    # fill then press Enter
playwright-cli type "text"                # type into focused element
playwright-cli press Enter                # press key
playwright-cli check e12                  # check checkbox/radio
playwright-cli uncheck e12
playwright-cli select e9 "value"          # select dropdown option
playwright-cli hover e4
playwright-cli drag e2 e8                 # drag and drop
playwright-cli upload ./file.pdf          # upload file
playwright-cli drop e4 --path=./img.png   # drop file onto element
```

**Alternative targeting**: use CSS selectors or Playwright locators directly:
```bash
playwright-cli click "#submit-button"
playwright-cli click "getByRole('button', { name: 'Submit' })"
playwright-cli click "getByTestId('login-btn')"
```

### Content extraction

```bash
playwright-cli eval "document.title"
playwright-cli eval "el => el.textContent" e5
playwright-cli eval "el => el.getAttribute('data-testid')" e5
playwright-cli --raw eval "JSON.stringify(performance.timing)"
```

### Capture evidence

```bash
playwright-cli screenshot
playwright-cli screenshot e5              # single element
playwright-cli screenshot --filename=bug.png
playwright-cli pdf --filename=page.pdf
```

### Debug inspection

```bash
playwright-cli console                    # all console messages
playwright-cli console warning            # filter by level: error | warning | info | debug
playwright-cli requests                   # network requests since load
playwright-cli request 5                  # details for specific request
playwright-cli highlight e5               # visual highlight on element
playwright-cli highlight e5 --style="outline: 3px dashed red"
playwright-cli highlight --hide           # remove all highlights
```

### Storage manipulation

```bash
playwright-cli state-save auth.json       # save cookies + storage
playwright-cli state-load auth.json       # restore cookies + storage

playwright-cli cookie-list
playwright-cli cookie-get session_id
playwright-cli cookie-set session_id abc123
playwright-cli cookie-delete session_id
playwright-cli cookie-clear

playwright-cli localstorage-list
playwright-cli localstorage-get theme
playwright-cli localstorage-set theme dark
playwright-cli localstorage-clear
```

### Network mocking

```bash
playwright-cli route "**/*.jpg" --status=404
playwright-cli route "https://api.example.com/**" --body='{"mock": true}'
playwright-cli route-list
playwright-cli unroute "**/*.jpg"
playwright-cli unroute                    # clear all mocks
```

### Tabs

```bash
playwright-cli tab-list
playwright-cli tab-new [url]
playwright-cli tab-select 0
playwright-cli tab-close [index]
```

### Dialogs

```bash
playwright-cli dialog-accept
playwright-cli dialog-accept "prompt text"
playwright-cli dialog-dismiss
```

## Output options

```bash
playwright-cli --raw snapshot             # strip headers, return only result
playwright-cli --json list                # wrap output as JSON
```

Use `--raw` when piping to other tools or parsing programmatically.

## Practical patterns

### Inspect a reported UI bug

```bash
playwright-cli open https://app.example.com
playwright-cli snapshot
playwright-cli click e3                   # navigate to broken page
playwright-cli snapshot --filename=before.yml
playwright-cli click e7                   # trigger the bug
playwright-cli console                    # check for errors
playwright-cli screenshot --filename=bug.png
playwright-cli snapshot --filename=after.yml
playwright-cli close
```

### Authenticate and preserve state

```bash
playwright-cli -s=prod open --persistent
playwright-cli goto https://app.example.com/login
playwright-cli fill e1 "user@example.com"
playwright-cli fill e2 "password"
playwright-cli click e3
playwright-cli state-save auth.json
playwright-cli close

# Later, restore session
playwright-cli -s=prod open --persistent
playwright-cli state-load auth.json
playwright-cli goto https://app.example.com/dashboard
```

### Capture before/after for a fix

```bash
playwright-cli open https://example.com
playwright-cli snapshot --filename=before.yml
# ... apply code changes, reload ...
playwright-cli reload
playwright-cli snapshot --filename=after.yml
diff before.yml after.yml
playwright-cli close
```

### Validate an end-to-end flow

```bash
playwright-cli open https://demo.playwright.dev/todomvc
playwright-cli fill e1 "Buy milk" --submit
playwright-cli fill e1 "Walk dog" --submit
playwright-cli check e21
playwright-cli screenshot --filename=todos.png
playwright-cli close
```

### UI review with user annotation

```bash
playwright-cli open https://example.com
playwright-cli show --annotate            # user draws and comments; you get annotated screenshot + notes
```

## Troubleshooting

| Symptom | Fix |
|---------|-----|
| Command not found | Use `npx playwright-cli` or install globally |
| Element ref not found | Re-run `snapshot`; page may have changed |
| Stale session | `playwright-cli close-all` or `kill-all` |
| Need visible browser | Add `--headed` to `open` |
| Large page snapshots too slow | Use `--depth=N` or snapshot specific element |
| Auth lost between commands | Use `--persistent` or `state-save` / `state-load` |

## When NOT to use this skill

- **Pure API testing** without a browser -> use `curl`, `fetch`, or API test tools
- **Full bugfix workflow** -> use `debug-and-fix`
- **Findings-only exploratory QA** -> use `web-qa-expert`
- **Static analysis or code review** -> no browser needed

## Example trigger phrases

- "Open this URL in a browser and take a screenshot"
- "Debug why this page isn't loading correctly"
- "Fill out this form and verify the result"
- "Check the console for errors after clicking"
- "Mock this API endpoint and reload the page"
- "Preserve my login session for later"
- "Run through this user flow in a real browser"
