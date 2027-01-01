---
name: document-release
version: 1.0.0
description: |
  Post-ship documentation update. After code ships, this skill reads all project
  docs, cross-references the changes, updates README/CLAUDE.md/CHANGELOG to match
  what was actually shipped, polishes release notes, and cleans up stale TODOs.
  Run after every meaningful deployment or feature completion.
  Triggers: "update docs", "sync documentation", "post-ship docs", "update readme",
  "write changelog", "write release notes", "document what changed"
triggers:
  - update docs
  - sync documentation
  - post-ship docs
  - update readme
  - write changelog
  - write release notes
  - document what changed
  - update after ship
  - release notes
  - post-deploy docs
allowed-tools:
  - Read
  - Write
  - Edit
  - Bash
  - Grep
  - Glob
  - AskUserQuestion
---

# /document-release — Post-Ship Documentation Update

Keep documentation honest. Code changes; docs must follow.

## When to Run

Run after:
- A feature is completed and deployed
- A bug fix ships to production
- A sprint or milestone is delivered
- Any time someone asks "are the docs up to date?"

---

## Preamble

```bash
TODAY=$(date +"%Y-%m-%d")
PROJECT_DIR=$(pwd)
GIT_BRANCH=$(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo "unknown")

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "📄 DOCUMENT-RELEASE — $TODAY"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "📁 Project : $PROJECT_DIR"
echo "🌿 Branch  : $GIT_BRANCH"
```

---

## Phase 1 — What Changed

### 1a — Read the diff

```bash
# What changed since last release/tag
git log --oneline -20 2>/dev/null
echo ""
echo "Files changed:"
git diff --name-only HEAD~10 2>/dev/null | sort
```

Ask the owner:
> "Which commits/work should I document? Or should I document everything since [last tag/date]?"

### 1b — Categorise changes

Group commits into categories:

| Category | Includes |
|---|---|
| **New features** | Added capability that didn't exist |
| **Improvements** | Existing feature made better |
| **Bug fixes** | Something broken now works |
| **Breaking changes** | Change that requires action from users/devs |
| **Under the hood** | Refactor, performance, dependencies — no user-visible change |
| **Documentation** | Docs-only changes |

---

## Phase 2 — Inventory Existing Docs

Read every doc file in the project:

```bash
# Find all documentation files
find . -name "*.md" \
  -not -path "*/node_modules/*" \
  -not -path "*/.git/*" \
  -not -path "*/.next/*" \
  2>/dev/null | sort

# Read each one and note what it covers
```

For each doc file, note:
- What it describes
- When it was last meaningfully updated
- Whether it reflects the current state of the code

---

## Phase 3 — Update Each Doc

### 3a — README.md

Check and update:

**Features section:**
- [ ] New features added to features list
- [ ] Removed/deprecated features removed from list
- [ ] Feature descriptions accurate to current behaviour

**Setup / Installation:**
- [ ] New environment variables documented
- [ ] Removed env vars cleaned up
- [ ] Version requirements updated (Node, etc.)
- [ ] Installation steps still accurate

**Project structure:**
- [ ] New folders/files documented
- [ ] Removed folders cleaned up
- [ ] Major architecture changes reflected

### 3b — CHANGELOG.md

CHANGELOG format (Keep a Changelog standard):

```markdown
# Changelog

All notable changes to this project will be documented in this file.
Format: [Keep a Changelog](https://keepachangelog.com)

## [Unreleased]

## [[VERSION]] — [TODAY]

### Added
- [New feature description — user-facing language, not commit message]
- [New feature 2]

### Changed
- [Existing feature changed — describe what changed and why]

### Fixed
- [Bug fixed — describe what the bug was and what the fix was]

### Removed
- [Removed feature — explain why]

### Security
- [Security fix — describe without giving attack vectors]

[Previous versions below]
```

**CHANGELOG voice rules:**
- Write for users/developers, not for git blame
- "Added ability to export reports as PDF" not "feat: pdf export"
- Past tense: "Added" not "Add"
- Brief but specific: "Fixed crash when submitting empty form" not "Fixed bug"

### 3c — CLAUDE.md (project context)

Check:
- [ ] Tech stack section still accurate
- [ ] Active agents still correct
- [ ] Architecture notes reflect what actually shipped
- [ ] Known issues / gotchas updated
- [ ] Common tasks section updated with new patterns

Add to "Notes" section:
```markdown
## [TODAY] — [Feature/Release Name]
[What shipped and any context for the next session]
```

### 3d — ARCHITECTURE.md (if exists)

Update if any of these changed:
- Database schema
- API structure
- Component hierarchy
- Data flow
- Infrastructure

### 3e — .env.example (if exists)

```bash
cat .env.example 2>/dev/null || echo "No .env.example"
```

- [ ] All new environment variables added with example/placeholder values
- [ ] Removed variables cleaned up
- [ ] Descriptions accurate

---

## Phase 4 — Clean Up TODOs

Scan for stale TODOs:

```bash
grep -rn "TODO\|FIXME\|HACK\|XXX\|TEMP\|@deprecated" \
  . \
  --include="*.ts" --include="*.tsx" --include="*.md" \
  --exclude-dir=node_modules \
  | grep -v ".git"
```

For each TODO found:
- Is it still valid? (issue still exists)
- Was it fixed in this release? → Delete the TODO
- Is it a known technical debt? → Add to ARCHITECTURE.md or CLAUDE.md
- Is it a future feature? → Create a `/spec` for it

---

## Phase 5 — Version Bump (if applicable)

For projects using semantic versioning:

```bash
cat VERSION 2>/dev/null || grep '"version"' package.json | head -1
```

Versioning guide:

| Change type | Version bump |
|---|---|
| Breaking change | Major (1.0.0 → 2.0.0) |
| New feature (non-breaking) | Minor (1.0.0 → 1.1.0) |
| Bug fix only | Patch (1.0.0 → 1.0.1) |
| Docs only | No bump needed |

```bash
# Update VERSION file if exists
# echo "1.2.0" > VERSION
# git add -A && git commit -m "docs: release documentation for v1.2.0"
```

---

## Phase 6 — Release Notes (for client delivery)

When shipping a deliverable to a client, generate release notes:

```markdown
# Release Notes — [VERSION or DATE]

**Project:** [PROJECT_NAME]
**Date:** [TODAY]
**Delivered by:** your team

---

## What's New

[Feature 1]
[What it does, in plain English, from the user's perspective]

[Feature 2]
[Plain English description]

---

## Improvements

[Improvement 1]
[What was improved and how it affects the user]

---

## Bug Fixes

[Bug fix 1]
[What was broken, what was fixed]

---

## How to Access

Live URL: [URL]
[Any login or access instructions]

---

## Questions?

Reply to this email or contact you@example.com.

```

Send via google-workspace-agent from `user2@example.com`.

---

## Phase 7 — Confirm to the owner

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
✅ DOCUMENTATION UPDATED
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

DOCS UPDATED
  README.md     [✅ updated / ⬜ no changes needed]
  CHANGELOG.md  [✅ updated / ⬜ created new]
  CLAUDE.md     [✅ updated / ⬜ no changes needed]
  .env.example  [✅ updated / ⬜ no changes needed]

TODO CLEANUP
  [N] TODOs reviewed — [N] deleted, [N] kept, [N] converted to specs

VERSION
  [✅ bumped to X.X.X / ⬜ no bump needed]

CLIENT RELEASE NOTES
  [✅ generated / ⬜ not needed this time]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## Quality Gates

- [ ] CHANGELOG entry written for every user-visible change
- [ ] README reflects current state (no outdated setup steps)
- [ ] New env vars documented in README + .env.example
- [ ] CLAUDE.md notes section updated with today's changes
- [ ] Stale TODOs cleaned up
- [ ] Client release notes generated if delivery was made
- [ ] All changes committed to git

---

## Edge Cases

**First release (no existing CHANGELOG):**
Create CHANGELOG.md from scratch.
Summarise the initial build under `## [1.0.0] — [TODAY]`.

**Large number of commits (20+):**
Don't document every commit — document meaningful changes.
Batch "under the hood" improvements into one line.

**Breaking change in a client project:**
Client release notes must explicitly state:
"Action required: [what the client/user needs to do differently]"
Never ship a breaking change without client communication.

**Docs conflict with code:**
Flag it. Don't silently pick one.
> "⚠️ README says [X], but code does [Y]. Which is correct? I'll update to match."
