---
name: deploy
version: 2.0.0
description: |
  Complete Vercel deployment workflow. Runs pre-deploy checks, executes the
  deploy, walks through the mandatory post-deploy checklist (framework preset,
  root directory, deployment protection, domain aliases), and surfaces the
  right URL to the owner. Prevents the #1 silent Vercel failure: framework preset null.
  Triggers: "deploy", "push to production", "deploy to Vercel", "go live",
  "ship it", "release", "vercel deploy"
triggers:
  - deploy
  - push to production
  - deploy to vercel
  - go live
  - ship it
  - release
  - vercel deploy
  - launch
allowed-tools:
  - Read
  - Write
  - Bash
  - AskUserQuestion
---

# /deploy — Vercel Deployment Checklist

Run before AND after every Vercel deployment.
Never skip — lessons from Sentinel-X (April 2026) apply to every project.

## Preamble

```bash
TODAY=$(date +"%Y-%m-%d")
PROJECT_DIR=$(pwd)
PACKAGE_JSON="$PROJECT_DIR/package.json"
VERCEL_JSON="$PROJECT_DIR/vercel.json"

echo "📁 Project: $PROJECT_DIR"
echo "📄 package.json: $([ -f "$PACKAGE_JSON" ] && echo "FOUND" || echo "NOT FOUND — wrong directory?")"
echo "📄 vercel.json: $([ -f "$VERCEL_JSON" ] && echo "FOUND" || echo "none (using defaults)")"

# Check git status
git status --short 2>/dev/null || echo "Not a git repo"
```

---

## Phase 1 — Pre-Deploy Checks

Run ALL of these before touching git:

### 1a — Build check

```bash
# Clean install and build
rm -rf .next/ out/ dist/ 2>/dev/null
npm ci                    # or: bun install / pnpm install
npm run build
echo "Build exit code: $?"
```

⛔ If build fails → STOP. Fix all errors first. Never deploy a broken build.

### 1b — TypeScript check

```bash
npx tsc --noEmit
echo "TypeScript exit code: $?"
```

⛔ If TypeScript errors → STOP. No `any` workarounds without the owner explicit approval.

### 1c — Environment variable audit

```bash
# List all env vars used in code
grep -r "process.env\." . \
  --include="*.ts" \
  --include="*.tsx" \
  --include="*.js" \
  -h | grep -o 'process\.env\.[A-Z_]*' | sort -u
```

For each `process.env.VAR_NAME` found:
- [ ] Exists in `.env.local` ✓
- [ ] Added to Vercel project settings ✓
- [ ] Sensitive vars use `NEXT_PUBLIC_` prefix ONLY when browser-safe ✓
- [ ] No API keys in `NEXT_PUBLIC_` vars ✓

### 1d — Mobile & production sanity

- [ ] Tested at 375px viewport (iPhone SE — smallest common)
- [ ] No horizontal scroll on mobile
- [ ] All images use `next/image` (no raw `<img>` tags)
- [ ] No console.log statements with sensitive data
- [ ] No `TODO` or `FIXME` in files being shipped

---

## Phase 2 — Deploy

### Option A — Via git push (standard)

```bash
# Stage and commit
git add -A
git status  # review what's staged

# Commit with meaningful message
git commit -m "feat: [brief description of what was built]

[Optional: bullet points of major changes if needed]

Co-Authored-By: Claude Sonnet 4.6 <you@example.com>"

# Push
git push origin main
echo "✅ Pushed — Vercel auto-deploy triggered"
```

### Option B — Redeploy from dashboard (settings change)

When you've changed framework preset, root directory, or env vars AFTER
the last deployment:
> "⚠️ Settings changed after last deploy — Vercel won't auto-rebind.
>  Go to Vercel dashboard → Deployments → Redeploy (WITHOUT build cache)."

### Option C — Force deploy via Vercel CLI

```bash
npx vercel --prod
```

---

## Phase 3 — Post-Deploy Checklist (MANDATORY)

Present this to the owner as manual tasks to verify in Vercel dashboard.
Never skip. Never assume Vercel auto-detected correctly.

### ✅ Task 1 — Framework Preset (CRITICAL — #1 silent failure)

```
Vercel dashboard → [Project] → Settings → Build & Development Settings
→ Framework Preset

Expected: "Next.js" (or your actual framework)
Bad value: null / "Other"

⚠️ If null or Other:
   Every URL returns 404 even when build is green and pages prerender.
   Set it to the correct framework, then Redeploy.
```

### ✅ Task 2 — Root Directory

```
Vercel dashboard → [Project] → Settings → Build & Development Settings
→ Root Directory

Check: does it point to where package.json lives?

If repo has a subfolder structure:
  - Monorepo with /dashboard → set to "dashboard"
  - App inside /app subfolder → set to "app"
  - Root package.json → leave blank / "."
```

### ✅ Task 3 — Deployment Protection

```
Vercel dashboard → [Project] → Settings → Deployment Protection

Decide BEFORE sharing the URL:
  Internal use only → KEEP protection on, share team-slug URL + login
  Public launch     → DISABLE protection

Never share a protected URL externally without warning.
```

### ✅ Task 4 — Domain Reality Check (your team Vercel Team)

```
⚠️ On the "your team" Vercel team:
Bare <project>.vercel.app NEVER works, even if dashboard shows
"Valid Configuration".

WORKING URL FORMATS:
  ✅ <project>-your team.vercel.app          (production alias)
  ✅ <project>-git-main-your team.vercel.app (branch alias)
  ✅ <subdomain>.<custom-domain>.com        (custom domain)

BROKEN:
  ❌ <project>.vercel.app                  (bare team alias)

Recommendation: Add a custom domain if a clean URL is required.
For internal previews: use the -your team.vercel.app alias.
```

### ✅ Task 5 — Production Redeploy After Settings Change

```
If you changed framework preset or root directory AFTER the latest deploy:
→ Vercel does not auto-rebind
→ Must manually trigger: Deployments tab → Redeploy → WITHOUT build cache

Signs you need this:
  - Changed framework preset from null → Next.js
  - Added a domain
  - Changed root directory
  - Updated build command
```

---

## Phase 4 — 404 Debug Decision Tree

When "URL returns 404" after deploy — ALWAYS check in this order:

```
1. Framework preset set to correct value?
   → If null/Other → SET IT, Redeploy, done
   ↓ If correct, continue

2. Root directory set correctly?
   → If wrong → Fix it, Redeploy
   ↓ If correct, continue

3. Using correct URL format?
   → If bare *.vercel.app → Use -your team.vercel.app alias
   ↓ If correct format, continue

4. Deployment protection disabled (for public URLs)?
   → If on → Disable or use authenticated team URL
   ↓ If off, continue

5. Redeployed AFTER changing any settings?
   → If not → Redeploy without build cache
   ↓ If yes, continue

6. Check build logs for SSG/ISR errors
   → Vercel dashboard → Deployments → latest → Build Logs
```

---

## Phase 5 — Custom Domain Setup

If adding a custom domain for the first time:

```bash
# Via Vercel CLI
npx vercel domains add <your-domain.com>

# Then in DNS settings (at registrar):
# Add CNAME: www → cname.vercel-dns.com
# Add A record: @ → 76.76.21.21
```

Verify propagation:
```bash
dig +short www.<domain.com>
nslookup <domain.com>
```

DNS propagation: usually 5–30 minutes, up to 48 hours.

---

## Phase 6 — Environment Variables

For each environment variable:

```bash
# Add via Vercel CLI
npx vercel env add [VAR_NAME] production

# Or pull existing to .env.local
npx vercel env pull .env.local
```

**Environment variable rules:**
- `NEXT_PUBLIC_*` = exposed to browser — NEVER put secrets here
- Non-prefixed vars = server-only — safe for API keys, DB URLs
- Never commit `.env.local` to git (already in .gitignore)
- Always add new vars to Vercel BEFORE they're needed in code

---

## Phase 7 — Confirm to the owner

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
✅ DEPLOYED: [PROJECT_NAME]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

LIVE URL
  [URL — use correct alias format, not bare *.vercel.app]

BUILD
  ✅ Build passed — [build time]
  ✅ TypeScript clean
  ✅ No critical console errors

POST-DEPLOY STATUS
  Framework preset  : [value — e.g. "Next.js"] ✅ / ⚠️ needs set
  Root directory    : [value] ✅ / ⚠️ needs check
  Deployment protect: [On / Off]
  Domain type       : [Custom domain / Team alias]

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
⚠️ MANUAL TASKS FOR the owner
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[List any items from checklist that need the owner action in dashboard]
OR "None — all verified ✅"

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## Quality Gates

- [ ] `npm run build` passes with zero errors
- [ ] `tsc --noEmit` passes with zero errors
- [ ] All env vars present in Vercel project settings
- [ ] No API keys in `NEXT_PUBLIC_` vars
- [ ] Post-deploy checklist surfaced to the owner (all 5 items)
- [ ] URL shared uses correct format (not bare *.vercel.app on your team team)
- [ ] Framework preset confirmed NOT null before sharing any URL

---

## Edge Cases

**Build passes locally, fails on Vercel:**
1. Check Node.js version mismatch (set in `package.json` `engines` field or Vercel settings)
2. Check for missing env vars (local .env.local vs Vercel project settings)
3. Check for absolute imports that work locally but not in Vercel build context

**Custom domain shows Vercel default page:**
Framework preset is null. Set it and redeploy.

**Multiple environments (staging + production):**
```bash
# Deploy to staging (preview branch)
git push origin staging

# Deploy to production (main branch)
git push origin main
```
Use separate env vars per environment in Vercel dashboard.

**Monorepo with multiple apps:**
Each app gets its own Vercel project with its own root directory.
Never try to deploy multiple apps from one Vercel project.
