---
name: deploy
version: 2.0.0
description: |
  Deployment workflow for any host. Detects what the project actually deploys to,
  runs the pre-deploy checks, performs the deploy, then verifies the deployed URL
  really serves, which a green build does not prove. Carries the known silent
  failures of the common hosts so a 404 after a successful build is diagnosed in
  order instead of guessed at.
  Triggers: "deploy", "push to production", "go live", "ship it", "release"
triggers:
  - deploy
  - push to production
  - go live
  - ship it
  - release
  - launch
allowed-tools:
  - Read
  - Write
  - Bash
  - AskUserQuestion
---

# /deploy

Run before AND after every deployment. The rule this skill exists for:

> **A green build does not mean the site serves.** Every platform has at least one
> setting that makes a perfectly built project return 404 on every URL. The build
> log will not tell you. Only fetching the real URL will.

## Phase 0 - Find out where this deploys

Do not assume. Read the repository:

```bash
# configuration that names a host
ls -a | grep -iE 'vercel.json|netlify.toml|wrangler.toml|fly.toml|railway.json|render.yaml|Procfile|Dockerfile|captain-definition|amplify.yml'
ls .github/workflows 2>/dev/null
# and what the project is built with
cat package.json 2>/dev/null | head -40 || cat requirements.txt pyproject.toml go.mod Gemfile 2>/dev/null | head -20
git remote -v
```

If that is conclusive, say which host you found and what told you. If two hosts
appear, or none does, **ask before deploying**. Deploying to the wrong place is
not a recoverable mistake when a live URL is already in use.

Record the answer in the project's own notes so the next run does not re-ask.

## Phase 1 - Pre-deploy checks

These are the same everywhere.

```bash
git status                  # nothing unexpected, nothing secret staged
rm -rf node_modules/.cache  # or the equivalent for the toolchain
<build command>             # must exit 0
<type check>                # must exit 0, where the language has one
```

- **Environment variables.** List every variable the code reads, then compare it
  against what the host has set. A variable that exists locally and not on the host
  is the second most common cause of "works on my machine, breaks in production".
- **Secrets.** Nothing secret in client-side code, nothing secret in the repository.
- **Small screens.** Check the real layout at 375px before shipping, not after.

Do not continue past a failing check. Fix it or stop and say so.

## Phase 2 - Deploy

Three routes, in order of preference:

1. **Push to the branch the host builds.** The normal path. Commit with a message
   that says what changed and why, then push.
2. **The host's CLI**, when the repository is not linked or a build must be forced.
3. **The host's dashboard**, which is also the only way to redeploy after changing a
   setting rather than the code.

## Phase 3 - Verify, do not assume

Fetch the deployed URL and read the status code. Do this every time.

```bash
curl -s -o /dev/null -w '%{http_code}\n' https://<the deployed url>/
```

Then check, in this order:

1. **Does the root URL return 200?** If not, go to Phase 4.
2. **Is the URL you are about to share the one that actually serves?** A dashboard
   can show a domain as correctly configured while that domain serves nothing.
   The only proof is a request. Never hand over a URL you have not fetched.
3. **Is access protection set the way this project needs?** Most hosts put preview
   and staging behind authentication by default. Decide before sharing: internal
   means leave it on and share the authenticated URL, public means turn it off.
   Never send someone a protected URL without saying so.
4. **Did you change a setting after the last build?** Settings changes usually do
   not rebind an existing deployment. Trigger a fresh deploy, without the build
   cache, or you are looking at the old one.

## Phase 4 - 404 after a successful build

Work down this list. Stop at the first thing that is wrong, fix it, redeploy, and
re-fetch.

1. **Does the host know what framework this is?** On platforms that auto-detect, a
   detection that came back empty routes nothing, and the build still passes. This
   is the single most common silent failure. Check it first, every time.
2. **Is the root directory right?** It must point at the folder holding the
   manifest. Monorepos and projects in a subfolder get this wrong constantly.
3. **Is the output directory right?** The host must be serving the folder the build
   actually wrote.
4. **Are you using a URL format this host really serves?** Some hosts have alias
   formats that look canonical and serve nothing.
5. **Is access protection returning 401 or 404 to you?** Some hosts hide protected
   deployments as 404 rather than 401, which looks exactly like a routing failure.
6. **Was there a deploy after the setting changed?** If not, redeploy without cache.
7. **Only now read the build log** for rendering and pre-render errors.

## Phase 5 - Custom domain

1. Add the domain in the host, and let it tell you the records it wants.
2. Add those records at the registrar. Take the values from the host's own
   instructions for your project, not from memory and not from another project:
   they differ per host and they change.
3. Wait for propagation, then fetch both the apex and the `www` form.
4. Confirm the certificate is issued and that HTTP redirects to HTTPS.

## Phase 6 - Environment variables

Set them through the host, per environment. After any change, redeploy: almost no
platform applies a new variable to an already-built deployment. Keep
`.env.example` current in the repository, with placeholders and never a real value.

## Phase 7 - Report

Give the person:

- the URL you actually fetched, and the status code it returned
- which environment it is, and whether it is protected
- anything they must do by hand, as a numbered list
- anything you could not verify, said plainly as not verified

## Quality gates

- [ ] Build and type check pass
- [ ] No secret in client code or in the repository
- [ ] Checked at 375px
- [ ] Deployed URL fetched and returning 200
- [ ] Protection set deliberately, not left at the default
- [ ] `.env.example` current

## Known silent failures, by host

Reference only. Find your host in Phase 0 first; nothing above assumes one.

| Host | The trap that passes the build and serves 404 |
|---|---|
| Vercel | Framework Preset set to null or Other routes nothing. Settings, Build and Development. Bare `<project>.vercel.app` may not serve on team accounts; use the production alias or a custom domain. Settings changes need a manual redeploy. |
| Netlify | Publish directory pointing at the repository root instead of the build output. A missing SPA redirect rule gives 404 on every path but `/`. |
| Cloudflare Pages | Build output directory wrong, or a Functions directory the project does not actually use. |
| GitHub Pages | Serving from the wrong branch or folder, and a project site served from a subpath needs the base path set in the build. |
| Railway, Render, Fly | No start command, or the process binding to localhost instead of `0.0.0.0`, or ignoring the injected `PORT`. |
| Any container host | The image builds and the container exits immediately. Read the container log, not the build log. |

If your host is not listed, the pattern still holds: find its equivalent of "what
framework is this", "which folder do I serve", and "which URL is real".


---

## About this copy

This is a host-neutral rewrite. The author's own version of this skill is written
around one platform, because that is the platform they deploy to, and a skill that
assumes your host is worse than useless to you. The method here is the same one.
What was taken out is a set of choices that were theirs to make and are yours to
make differently: detect what your project actually runs on, then apply it.
