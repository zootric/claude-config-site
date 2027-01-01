---
name: security-audit
version: 1.2.0
description: |
  Chief Security Officer audit. Secrets archaeology (finds hardcoded keys/tokens),
  OWASP Top 10 check, STRIDE threat model, SQL injection scan, auth boundary review,
  and dependency vulnerability audit. Extended sweep covers XSS, CSRF, SSRF, path
  traversal, file uploads, password reset flows, session management, JWT secrets,
  CORS, rate limits, exposed staging/test environments, default credentials,
  webhook signatures, server-side payment enforcement, IDOR/BOLA, input validation,
  sensitive data in logs, and exposed source maps. Auth/login hardening: trusted
  provider first, server-side input validation, rate limits + account lockouts,
  password hashing, no user enumeration in error messages. Produces
  severity-ranked findings with specific fix instructions. Saves report to
  .claude/security/.
  Triggers: "security audit", "security check", "find vulnerabilities", "cso review"
triggers:
  - security audit
  - security check
  - find vulnerabilities
  - cso review
  - check for security issues
  - audit security
  - find secrets in code
allowed-tools:
  - Bash
  - Read
  - Write
  - Grep
  - Glob
  - Agent
  - AskUserQuestion
  - WebSearch
---

> **Placeholders:** `YOUR_PROVIDER` stands for a product name that was
> removed. Fill it in before running any command below. A search or a check
> left unfilled will run, find nothing, and look like a pass.

# /security-audit — CSO Security Audit

Find vulnerabilities before attackers do.

## When to Run

- Before any public launch
- Before a client security review
- After a significant architecture change
- Periodically (at least quarterly for active projects)

---

## Preamble

```bash
TODAY=$(date +"%Y-%m-%d")
PROJECT=$(basename "$(pwd)")
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🔒 SECURITY AUDIT — $TODAY"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Project: $PROJECT"
```

---

## Phase 1 — Secrets Archaeology

Find hardcoded secrets, tokens, and credentials:

```bash
echo "=== Potential secrets ==="
grep -rn \
  --include="*.ts" --include="*.tsx" --include="*.js" --include="*.env" \
  --include="*.json" --include="*.yaml" --include="*.yml" \
  --exclude-dir=node_modules --exclude-dir=.git \
  -E "(api_key|apikey|api-key|secret|password|token|bearer|private_key)\s*[=:]\s*['\"][^'\"]{8,}" \
  . 2>/dev/null | head -20

echo ""
echo "=== .env files check ==="
find . -name ".env" -not -path "*/node_modules/*" 2>/dev/null
find . -name ".env.local" -not -path "*/node_modules/*" 2>/dev/null

echo ""
echo "=== Git history for secrets (last 20 commits) ==="
git log --all --full-diff -p --diff-filter=A -S "password\|secret\|api_key\|token" 2>/dev/null | head -50 || echo "N/A"
```

Flag ANY hardcoded secret as CRITICAL.

---

## Phase 2 — .gitignore Check

```bash
echo "=== Sensitive files in .gitignore? ==="
cat .gitignore 2>/dev/null | grep -E "\.env|secret|key|credential" | head -10

echo ""
echo "=== Any secrets accidentally committed? ==="
git ls-files | grep -E "\.env$|\.env\.local$|secret\.|\.pem$|\.key$" 2>/dev/null
```

---

## Phase 3 — OWASP Top 10 Check

For each OWASP item, scan the codebase:

**A01 — Broken Access Control:**
```bash
# Check: are ALL API routes auth-protected?
grep -rn "export.*GET\|export.*POST\|export.*PUT\|export.*DELETE" \
  app/api/ --include="*.ts" 2>/dev/null | head -20
# Then for each: does it check auth before executing?
```

**A02 — Cryptographic Failures:**
```bash
# Sensitive data stored unencrypted?
grep -rn "password\|credit_card\|ssn\|dob" \
  --include="*.ts" --exclude-dir=node_modules . 2>/dev/null | head -10
```

**A03 — Injection:**
```bash
# SQL injection: raw string interpolation in queries?
grep -rn "YOUR_PROVIDER.*\`.*\${" --include="*.ts" --exclude-dir=node_modules . 2>/dev/null
grep -rnE '\.query\(.*\$\{' --include="*.ts" --exclude-dir=node_modules . 2>/dev/null
```

**A07 — Identification & Authentication:**
```bash
# Session management, JWT handling
grep -rn "jwt\|session\|cookie" --include="*.ts" --exclude-dir=node_modules . 2>/dev/null | head -10
```

**A09 — Security Logging & Monitoring:**
```bash
# Are errors logged?
grep -rn "catch\s*(" --include="*.ts" --exclude-dir=node_modules . 2>/dev/null | head -10
```

---

## Phase 3B — Extended Vulnerability Sweep

Infrastructure-level items (least-privilege database roles, HSTS, `sslmode=require`, your host's WAF, DDoS) are mapped in `/production-readiness` (Tier A security, Tier C).

Run every check. Skip only with a stated reason (e.g. "no file uploads in this app").

### XSS (Cross-Site Scripting)
```bash
grep -rn "dangerouslySetInnerHTML\|innerHTML\s*=\|document.write" \
  --include="*.tsx" --include="*.ts" --exclude-dir=node_modules . 2>/dev/null | head -10
```
- [ ] Every `dangerouslySetInnerHTML` input is sanitised (DOMPurify) or fully static
- [ ] User-generated content never rendered as raw HTML
- [ ] URL params never echoed into the DOM unescaped

### CSRF (Cross-Site Request Forgery)
- [ ] Auth cookies use `SameSite=Lax` or `Strict`
- [ ] State-changing operations are POST/PUT/DELETE — never GET
- [ ] If cookies are `SameSite=None`: CSRF tokens on every mutating endpoint

### File Uploads
```bash
grep -rn "formData\|multipart\|upload" app/api/ --include="*.ts" --exclude-dir=node_modules 2>/dev/null | head -10
```
- [ ] File type validated server-side by content (not just extension/MIME header)
- [ ] Size limit enforced server-side
- [ ] Uploaded files stored outside the web root / in object storage — never executable paths
- [ ] Filenames regenerated server-side (never trust the client filename)

### Path Traversal
```bash
grep -rn "readFile\|readdir\|createReadStream\|path.join" app/ --include="*.ts" --exclude-dir=node_modules 2>/dev/null | head -10
```
- [ ] No user input flows into filesystem paths without sanitising `..` and absolute paths

### SSRF (Server-Side Request Forgery)
```bash
grep -rn "fetch(\|axios" app/api/ --include="*.ts" --exclude-dir=node_modules 2>/dev/null | grep -i "req\.\|body\.\|params\.\|searchParams" | head -10
```
- [ ] Server never fetches a user-supplied URL without an allowlist
- [ ] Internal/metadata IPs (169.254.x, 10.x, localhost) blocked for any proxied fetch

### Password Reset Flow
- [ ] Reset tokens: single-use, expire ≤1 hour, cryptographically random
- [ ] Response identical whether the email exists or not (no user enumeration)
- [ ] Old sessions invalidated after a successful reset

### Session Management
- [ ] Cookies: `HttpOnly`, `Secure`, `SameSite` set
- [ ] Session rotated on login (no session fixation)
- [ ] Logout actually invalidates server-side, not just clears the cookie
- [ ] Sensible session expiry (not infinite)

### JWT Secrets
```bash
grep -rn "jwt.sign\|jsonwebtoken\|jose" --include="*.ts" --exclude-dir=node_modules . 2>/dev/null | head -10
```
- [ ] Secret from env var — never hardcoded, never a guessable string
- [ ] Algorithm pinned (reject `alg: none`; don't accept HS256 when expecting RS256)
- [ ] Short expiry with refresh flow — no year-long tokens
- [ ] Tokens verified on EVERY request server-side, payload never trusted client-side

### CORS
```bash
grep -rn "Access-Control-Allow-Origin\|cors" --include="*.ts" --exclude-dir=node_modules . 2>/dev/null | head -10
```
- [ ] No `Access-Control-Allow-Origin: *` on authenticated endpoints
- [ ] Never `*` combined with `Allow-Credentials: true`
- [ ] Origin allowlist is explicit, not a reflected request origin

### Rate Limits
- [ ] Login, signup, password reset, OTP endpoints rate-limited (per IP + per account)
- [ ] Expensive endpoints (AI calls, email sends, exports) rate-limited
- [ ] Recommend Upstash Ratelimit / your host's WAF where nothing exists

### Exposed Test & Staging Environments
- [ ] Staging/preview URLs behind auth (your host's deployment protection) or noindexed at minimum
- [ ] No debug/test endpoints (`/api/test`, `/api/debug`, `/api/seed`) reachable in production
- [ ] Feature-flagged unreleased pages actually blocked server-side, not just hidden

### Default Credentials
- [ ] No admin/admin, test/test, or vendor-default logins anywhere (CMS, DB, dashboards)
- [ ] Seed-data users removed or disabled in production
- [ ] DB and service dashboards not exposed with default ports + default auth

### Webhook Endpoints
```bash
grep -rn "webhook" app/api/ --include="*.ts" --exclude-dir=node_modules 2>/dev/null | head -10
```
- [ ] EVERY webhook verifies the provider signature (the payment provider `YOUR_PROVIDER-signature`, Svix, HMAC) before processing
- [ ] Raw body used for signature verification (not the parsed body)
- [ ] Unsigned/invalid requests rejected with 401 and logged

### Payment & Subscription Enforcement
- [ ] Paid-feature checks happen SERVER-SIDE on every request — never only in UI state
- [ ] Prices/amounts come from the server or provider — never from the client payload
- [ ] Subscription status read from the payment provider or DB, not from localStorage/JWT claims the client can replay

### Input Validation (API Trust Boundary)
- [ ] Every API route validates body/params with a schema (zod or equivalent) before use
- [ ] No mass-assignment: only expected fields extracted, never `...body` spread into DB writes
- [ ] IDs from the client always checked against the session user (see Phase 5 IDOR/BOLA)

### Sensitive Data in Logs
```bash
grep -rn "console.log\|logger" --include="*.ts" --exclude-dir=node_modules . 2>/dev/null | grep -iE "password|token|secret|authorization|card|email" | head -10
```
- [ ] No passwords, tokens, auth headers, or full PII in logs
- [ ] Error responses don't leak stack traces or internal paths to the client

### Exposed Source Maps
```bash
grep -rn "productionBrowserSourceMaps\|sourcemap" next.config.* vite.config.* 2>/dev/null
find .next -name "*.map" 2>/dev/null | head -5
```
- [ ] Source maps disabled in production builds (or upload-only to the error tracker, never public)

---

## Phase 3C — Auth & Login Hardening

The login screen is the most attacked surface in any app. Run this on every
project with auth — and BEFORE building auth into any new app.

### Rule zero: don't build your own auth
- [ ] Auth handled by a trusted provider — the database platform Auth (house default), the auth provider,
      the backend platform Auth, or Auth0 — not hand-rolled sessions/passwords
- [ ] If custom auth exists: flag as HIGH, plan migration; the checks below
      become CRITICAL instead of confirmations

### Server-side validation of auth inputs
```bash
grep -rn "signIn\|signUp\|login\|register" app/api/ app/actions/ --include="*.ts" -l 2>/dev/null | head -5
```
- [ ] Email, password, username re-validated and sanitised SERVER-SIDE on every
      auth endpoint (schema-validated: zod or equivalent) — client checks are UX only
- [ ] Length caps on every field (a 1MB "password" is a DoS vector)

### Rate limiting + account lockouts
- [ ] Login rate-limited per IP AND per account (bots rotate IPs)
- [ ] Progressive lockout/backoff after repeated failures (e.g. 5 fails → 15 min);
      provider setting where available (the database platform/Auth0 have this — verify it's ON)
- [ ] Signup, password reset, and OTP endpoints rate-limited too (already in 3B —
      confirm they include the auth endpoints specifically)
- [ ] CAPTCHA/Turnstile on login after failed attempts, if the provider supports it

### Password storage
```bash
grep -rn "createHash\|md5\|sha1\|sha256" --include="*.ts" --exclude-dir=node_modules . 2>/dev/null | grep -i "password" | head -5
```
- [ ] Passwords NEVER stored or logged in plain text — anywhere, including "temp" tables
- [ ] Hashing is bcrypt/argon2 (provider default) — NOT plain md5/sha, NOT reversible
      encryption; finding `sha256(password)` = CRITICAL
- [ ] No password field ever returned by an API response or written to logs

### No user enumeration via error messages
- [ ] Login failure says "Incorrect email or password" — never "email not found"
      vs "wrong password"
- [ ] Signup with an existing email doesn't confirm the account exists in the UI
      response (send the "you already have an account" info by EMAIL instead)
- [ ] Password reset responds identically for existing and unknown emails (3B check —
      re-verify here)
- [ ] Response TIMING roughly uniform (a fast-fail on unknown emails leaks the same info)

---

## Phase 4 — Dependency Audit

```bash
npm audit 2>&1 | tail -20
```

Flag:
- Critical: CRITICAL severity
- High: HIGH severity
- Note: MODERATE severity (track, fix before next major release)

---

## Phase 5 — Auth Boundary Review

Map the auth model:
- Which routes are public?
- Which routes require auth?
- Are auth checks at the API layer (server-side)?
- Can a user access another user's data? (IDOR check)
- Is the database platform service role key ever used in client-side code? (Critical if yes)

```bash
# Service role key in client-side code?
grep -rn "SERVICE_ROLE\|service_role" \
  --include="*.tsx" app/ components/ --exclude-dir=node_modules . 2>/dev/null
```

---

## Phase 6 — Security Report

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
🔒 SECURITY AUDIT — [PROJECT]
Date: [TODAY]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

CRITICAL ([N] — must fix before launch):
  SEC-1: [Finding] — [file:line]
    Fix: [Specific instruction]

HIGH ([N]):
  SEC-2: [Finding] — [file:line]
    Fix: [Specific instruction]

MEDIUM ([N]):
  SEC-3: [Finding]

LOW ([N]):
  SEC-4: [Finding]

DEPENDENCY AUDIT:
  Critical:  [N]
  High:      [N]
  Moderate:  [N]

VERDICT:
  [🔴 Not safe to launch / 🟡 Launch with fixes / ✅ Clear to launch]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

Save report to: `.claude/security/security-[DATE].md`

---

## Phase 7 — Fix Critical Issues

For every CRITICAL finding:
- Fix it immediately in this session
- Re-run the specific check to verify the fix
- Update the report with ✅ Fixed status

---

## Quality Gates

- [ ] Secrets archaeology completed
- [ ] OWASP Top 10 scanned
- [ ] Extended vulnerability sweep completed (every Phase 3B check run or skipped with reason)
- [ ] Dependency audit run
- [ ] Auth boundary reviewed (incl. IDOR/BOLA)
- [ ] Report saved to .claude/security/
- [ ] All CRITICAL findings fixed or documented with mitigation


---

## Stack note

Where this copy says "the payment provider", "the database platform", "the auth
provider" and so on, a product name was removed, and it means whichever one the
project in front of you already uses. Where it names a tool outright, that name
is part of the method and was left alone.

Work that out before you act on this skill: read the dependency manifest, the
environment example file and the existing configuration. If it is still ambiguous,
ask. Then apply the method to that provider, on its own terms.

Commands and code in this file may contain `YOUR_PROVIDER` where a real name was
removed. Fill those in before running anything. A search or check left unfilled will
run, find nothing, and look like a pass.
