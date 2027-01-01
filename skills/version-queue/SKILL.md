---
name: version-queue
version: 1.0.0
description: |
  Read-only version and release queue dashboard. Shows the current version,
  pending changes since last release, open PRs and their status, and the
  recommended next version bump (major/minor/patch). No mutations.
  Triggers: "version queue", "what version are we on", "next release", "release status"
triggers:
  - version queue
  - what version are we on
  - next release
  - release status
  - show version
  - whats the current version
  - landing queue
allowed-tools:
  - Bash
  - Read
  - Glob
---

# /version-queue — Release and Version Status Dashboard

Read-only. Shows what version we're on, what's pending, and what the next bump should be.

## When to Run

- Before creating a release
- To check what's changed since the last release
- When you need to know the current version number

---

## Preamble

```bash
TODAY=$(date +"%Y-%m-%d")
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "VERSION QUEUE — $TODAY"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
```

---

## Phase 1 — Current Version

```bash
# Package.json version
cat package.json 2>/dev/null | grep '"version"' | head -1

# Git tags (release history)
git tag --sort=-version:refname 2>/dev/null | head -10

# Last tagged commit
git describe --tags --abbrev=0 2>/dev/null || echo "No tags found"
```

---

## Phase 2 — Pending Changes

```bash
# Commits since last tag
LAST_TAG=$(git describe --tags --abbrev=0 2>/dev/null || echo "HEAD~20")
git log "$LAST_TAG"..HEAD --oneline 2>/dev/null | head -30

# Changed files since last tag
git diff --name-only "$LAST_TAG"..HEAD 2>/dev/null | sort | head -20
```

---

## Phase 3 — Open PRs

```bash
gh pr list --state open 2>/dev/null | head -10
```

For each open PR: title, author, status checks, merge-ready?

---

## Phase 4 — Recommended Version Bump

Based on commits since last tag, determine the bump:

Analyse commit messages:
- Contains `BREAKING CHANGE` or `!:` → **MAJOR** bump
- Contains `feat:` → **MINOR** bump
- Contains `fix:`, `chore:`, `docs:`, `refactor:` → **PATCH** bump

```
COMMIT ANALYSIS
─────────────────────────────
Breaking changes:  [N]
New features:      [N]
Bug fixes:         [N]
Other:             [N]
```

---

## Phase 5 — Version Queue Dashboard

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
VERSION QUEUE
Date: [TODAY]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
CURRENT VERSION:   [version from package.json]
LAST RELEASE TAG:  [last git tag]
COMMITS PENDING:   [N] commits since last release

RECOMMENDED NEXT:  [MAJOR / MINOR / PATCH]
NEXT VERSION:      [calculated next version]

OPEN PRs: [N]
  #[N]  [title] — [status]
  #[N]  [title] — [status]

PENDING CHANGES:
  [category]: [N] commits
  feat:  [list of feat commits]
  fix:   [list of fix commits]
  other: [count]

RELEASE READY:  [Yes — run /ship then /land-and-deploy / PRs still open]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## Quality Gates

- [ ] Current version identified
- [ ] Pending commits listed
- [ ] Open PRs shown
- [ ] Recommended bump determined
- [ ] Dashboard output clean
- [ ] NO mutations made (read-only)
