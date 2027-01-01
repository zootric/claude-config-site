---
name: production-readiness
description: Engineering readiness map: 111 production concepts (rate limiting through postmortems) sorted into what every backend needs, what a project triggers (payments, webhooks, background jobs, multi-tenant, realtime, mobile apps, user-supplied URLs, real traffic, OAuth), what your own platform already handles, and what does not apply to your architecture. Use at project kickoff to record triggers, when building backend features, in code and plan review, and before launch.
---

# Production Readiness: the 111-point map

Every concept from the list of 111 production concerns is placed **exactly once**
below, so coverage is auditable. `[n]` is its number on that list.

Most of these are not things to build. They split four ways:

| Tier | Meaning | What you do |
|---|---|---|
| **A** | Every project with a backend | Apply always |
| **B** | Triggered by what the project does | Apply when the trigger is true |
| **C** | The platform already does it | Verify the setting; never rebuild it |
| **D** | Does not apply to this architecture | Do not add it; write down why |

**Tiers A and B are the same for everyone, and they are written out below. Tiers C
and D are not, and cannot be.** Which concerns your platform already handles
depends entirely on what you deploy to: a managed serverless host covers a dozen of
them out of the box, a virtual machine covers none of them, and the same concept
moves between C and D depending on your architecture. Sorting C and D for your own
stack is the first thing to do, not something to copy from someone else.

## How to use

1. **Kickoff:** decide which B triggers are true and record them in the project's
   own notes under `## Production readiness` (template at the bottom). A static
   site with no backend skips Tier A entirely.
2. **Sort C and D once per stack**, using the method below, and write the result
   into the project notes. Redo it when the platform changes, not per feature.
3. **While building:** apply Tier A always, and the Tier B items whose trigger is
   true.
4. **Before launch:** walk Tier A and the triggered B items and check each one.

## Tier A: every project with a backend

API routes, server actions or a database. Apply all of these.

**Traffic and safety**
- **[1] Rate limiting:** every public endpoint, every auth route, and anything that sends SMS or email or calls a paid API. Use the project's existing limiter, or Upstash Ratelimit.
- **[11] Timeouts:** every outbound `fetch` gets `AbortSignal.timeout(ms)`; set `maxDuration` per route. A fetch with no timeout hangs until the function dies.
- **[39] Race conditions:** check-then-act on shared data runs in one transaction or is enforced by a unique constraint; forms guard against double submit.
- **[90] Serverless limits:** know them before designing: function `maxDuration`, the 4.5 MB request body (large uploads go straight to storage via signed URLs), memory. Functions are stateless.
- **[91] Latency:** the hosting platform function region = database region. A function in one region querying a database in another adds roughly 100 to 250 ms to every query.

**Data**
- **[2] Caching:** decide per route: static, ISR (`revalidate`), or dynamic. Never put per-user data in a shared cache.
- **[50] Cache invalidation:** every write that changes cached data calls `revalidateTag`/`revalidatePath` or deletes the Redis key. A stale page after a save is a bug.
- **[25] Database indexing:** index every foreign key and every column used in `WHERE` or `ORDER BY` on a table that will grow. Multi-tenant: composite indexes led by the tenant id.
- **[26] Query optimization:** select only the columns needed; paginate every list (cursor pagination on large tables); run `EXPLAIN ANALYZE` on anything slow.
- **[27] N+1 queries:** never query inside a loop. Use joins, `inArray`, or the ORM's relational `with`.
- **[28] Connection pooling:** pooled URL for the app, direct only for migrations (global CLAUDE.md, Data Durability & Scaling).
- **[81] Database migrations:** migration files only; expand/contract for destructive changes (global CLAUDE.md).
- **[82] Schema versioning:** migrations are committed and numbered; the production schema always equals a commit; nobody hand-edits production.
- **[84] Backups:** documented, with a **tested** restore (global CLAUDE.md).
- **[83] Disaster recovery:** next to the backup policy, write the RPO (how much data you can afford to lose) and RTO (how long a full restore takes, as measured in the rehearsal).

**Security** (depth: `/security-audit`)
- **[67] Secrets management:** server-only env vars, never `NEXT_PUBLIC_` for a secret; rotate on any leak.
- **[68] IAM / least privilege:** the app's database role cannot run DDL; service-role keys stay server-side; the hosting platform, GitHub and database access limited to who needs it.
- **[71] TLS:** HTTPS only, no mixed content. the hosting platform already sends `Strict-Transport-Security: max-age=63072000` on every deployment (verified on live sites 2026-10-29), so a missing HSTS header in the repo is **not** a gap. Set your own only to add `includeSubDomains`/`preload`, and only once every subdomain serves HTTPS.
- **[73] Encryption in transit:** database connections use `sslmode=require`.
- **[76] CORS:** no wildcard `*` on authenticated APIs; allow-list origins.
- **[77] CSRF:** Server Actions check the origin for you; custom route handlers that authenticate by cookie must verify `Origin` or use a token.
- **[78] SQL injection:** the ORM or parameterized queries only; inside raw `sql`, values go in placeholders, never string interpolation.
- **[79] XSS:** no `dangerouslySetInnerHTML` with user content unless sanitized (DOMPurify); rich-text editors sanitize on save **and** on render; a CSP header is set.

**Shipping and operating**
- **[6] CI/CD:** a PR gate (typecheck, lint, test, build) per the devops-agent pipelines; production deploys only from git.
- **[108] Dependency hell:** lockfile committed, one package manager per repo, `npm audit` in CI, upgrades deliberate.
- **[55] Rollbacks:** code rolls back with the hosting platform instant rollback, which only works if migrations stay backward-compatible with the previous deploy.
- **[56] Health checks:** a `/api/health` route that checks database reachability, polled by the uptime monitor.
- **[58] Monitoring:** an external uptime monitor on the production URL; the hosting platform observability on.
- **[59] Logging:** structured JSON logs (level, route, request id, tenant/user id) on every server error. Never log secrets, tokens, full card numbers or unnecessary personal data.
- **[62] Alerts:** a named person is notified when production is down or errors spike. An alert nobody receives does not exist.
- **[66] Observability:** instrument with `/observability-and-instrumentation`.
- **[109] Production incidents:** follow the devops-agent runbook: confirm, assess, roll back first if the cause is unknown, then fix.
- **[88] Cost optimization:** find your platform's spend cap and switch it on; know what your database costs when idle and what it does when it wakes; meter and cap every AI or paid-API call per user.
- **[97] DNS:** follow the the hosting platform Deployment Checklist; record the registrar and DNS records in the project CLAUDE.md.

---

## Tier B: triggered by what the project does

If a trigger is true, every item under it applies.

### B1: Takes payments or moves money
- **[14] Idempotency:** every create that costs money takes an idempotency key, passed through to the provider (the payment provider `Idempotency-Key`, the payment provider receipt). A retried request must never charge twice.
- **[37] Pessimistic locking:** `SELECT … FOR UPDATE` when decrementing a balance or stock, or allocating something scarce (a phone number, a table, a seat).
- **[19] Saga pattern:** a flow that touches several systems (charge → buy the messaging provider number → provision) records each step and has a compensating action for each (refund, release the number), so a crash mid-way can resume or unwind.
- **[18] Distributed transactions:** don't. One Postgres plus the saga in [19].
- **[40] Deadlocks:** lock rows in a consistent order, keep transactions short, never call an external API while holding a row lock.

### B2: Receives webhooks or depends on third-party APIs
the messaging provider, the payment provider, Anthropic, Meta: any external service.
- **[101] Webhooks:** verify the signature, enforce a timestamp tolerance, return 2xx fast, process out of band, and dedupe on the event id.
- **[17] Event-driven architecture:** store the raw event first, then process it, so a failure can be replayed.
- **[12] Retries:** retry only transient failures (network errors, 429, 5xx), never 4xx.
- **[13] Exponential backoff:** with jitter, a capped attempt count, and `Retry-After` honoured.
- **[10] Circuit breakers:** after N consecutive failures to a dependency, stop calling it for a cool-off period and show a graceful fallback instead of stacking timeouts. A counter in Redis is enough.
- **[96] Clock skew:** use database time (`now`) for expiry and ordering; allow tolerance on webhook timestamps and token expiry.

### B3: Background, scheduled or long-running work
- **[15] Message queues:** anything slow, retryable or fan-out goes to a queue or durable workflow (the hosting platform Queues/Workflow, Upstash QStash, Inngest, Trigger.dev), never the request handler.
- **[20] Dead letter queues:** after max retries, park the job with its error and alert. Never drop work silently.
- **[21] Cron jobs:** the hosting platform Cron protected by `CRON_SECRET`; idempotent, so it is safe to run twice or late.
- **[38] Distributed locks:** stop overlapping cron or worker runs with a Postgres advisory lock (`pg_try_advisory_lock`).
- **[44] Backpressure:** bound worker and fan-out concurrency; in media or streaming pipelines, drop or buffer deliberately rather than letting memory grow.

### B4: Multi-tenant, or several people editing the same records
RLS and a tenant id on every business table are already a global rule (CLAUDE.md).
- **[36] Optimistic locking:** records people edit concurrently (jobs, quotes, orders, settings) carry a version or `updated_at` that the update checks; on conflict, tell the user rather than silently overwriting.
- **[35] Eventual consistency:** after a write, revalidate what that user sees (read-your-writes). Caches, replicas and webhooks lag.

### B5: Realtime or streaming
Live boards, chat, notifications, AI token streaming.
- **[22] WebSockets:** serverless functions can't hold sockets; use the database platform Realtime, Pusher or Ably.
- **[16] Pub/sub:** tenant-scope every channel and enforce RLS on it.
- **[24] Server-sent events:** AI and progress streaming over SSE / `ReadableStream`; set `maxDuration`; when the client disconnects, abort the upstream call so you stop paying for tokens.
- **[23] Long polling:** only as a fallback where realtime is unavailable; prefer SSE.

### B6: Ships native or mobile apps
Swift, Expo/React Native, Capacitor. You cannot roll back an app that is already on a user's phone.
- **[102] API versioning:** old app versions keep calling the API for months. Version the endpoints the app depends on (`/api/v1`) and never break a live version. The same applies to any public API a third party consumes.
- **[103] Semantic versioning:** semver for app releases, plus a minimum-supported-version check that can force an update.
- **[51] Feature flags:** a remote kill switch for risky features, because a bad build can't be pulled from devices. Equally useful for risky web launches.
- **[41] Memory leaks:** Swift: retain cycles (`[weak self]`) and observers never removed; JS: listeners and intervals never cleared. Profile with Instruments.
- **[43] Thread safety:** Swift 6 strict concurrency: UI on `@MainActor`, shared mutable state inside actors, no data races.
- **[42] Garbage collection:** ARC in Swift and the JS engine manage memory for you; what you control is [41]. Nothing to build.

### B7: Fetches user-supplied URLs or files
- **[80] SSRF:** server-side fetch of a user URL: http/https only; resolve DNS and block private, loopback, link-local and cloud-metadata addresses (`10/8`, `172.16/12`, `192.168/16`, `127/8`, `169.254.169.254`); cap size and time; don't follow redirects into internal space. Uploads: validate type and size, store in object storage.

### B8: Real traffic: paying customers or more than ~1,000 users
- **[63] SLOs:** a written target per product, e.g. "99.9% of requests succeed, p95 under 1 s, over 30 days".
- **[64] SLIs:** the measurements behind it: success rate and p95/p99 latency from the hosting platform observability.
- **[65] Error budgets:** the 0.1% you are allowed to fail. If it's burned, pause features and fix reliability. Keep it informal at our size.
- **[93] P99 latency:** watch p95/p99, never the average.
- **[94] Tail latency:** slow outliers are usually one N+1 query, a missing index, or a cold database.
- **[92] Throughput:** load test before launch and before any traffic spike (devops-agent: k6 at 100 VUs).
- **[61] Metrics:** system (error rate, queue depth, database connections) and business (signups, orders) on one dashboard.
- **[60] Distributed tracing:** once a request crosses function → queue → worker → third party, propagate a request id and use the hosting platform/OpenTelemetry tracing.
- **[110] On-call:** name who receives alerts and when; for client sites, match what the support terms promise.
- **[111] Postmortems:** after any incident: what happened, why monitoring missed it, the fix. Blameless, written within 48 hours.
- **[45] Autoscaling:** set your database's compute minimum and maximum deliberately. If it suspends while idle, the first request after a quiet period pays a cold start; decide whether that is acceptable on your plan.
- **[89] Cold starts:** serverless and database cold starts hit the first user; keep critical paths lean and consider a non-zero minimum compute for paid products.
- **[29] Read replicas:** only once reads saturate the primary; mind replica lag ([35]).
- **[31] Partitioning:** only for very large append-only tables (call logs, messages, events), by time, as they approach tens of millions of rows.

### B9: Auth beyond plain email and password
- **[69] OAuth:** use the auth library (Better Auth, the database platform Auth); state and PKCE; exact redirect URIs.
- **[70] JWT rotation:** short-lived access tokens with refresh; know how to rotate the signing secret before you need to.

---

---

## Tier C: your platform already does it

Verify the setting. Never rebuild these yourself, and never assume them either: an
item is Tier C only once you have found where your platform says it does it.

Work through these concepts against your own platform's documentation and settings,
and write the verdict next to each one in the project notes:

- **[3] Load balancing** and **[4] Reverse proxies:** does traffic reach more than
  one instance without you configuring it?
- **[5] API gateways:** is there routing and middleware in front of your code?
  Rate limiting ([1]) is almost never included, so it stays yours.
- **[46] Horizontal scaling:** does the platform add instances under load? If it
  does, your code must hold no state in memory between requests.
- **[47] Vertical scaling:** where is the instance or function size set, and what
  is the ceiling on your plan?
- **[48] CDN** and **[49] Edge caching:** are static assets served from an edge
  automatically, and what is the default for dynamic routes? Caching headers are
  usually still your decision.
- **[52] Blue-green deployment** and **[53] Canary releases:** are deployments
  immutable and promoted atomically, and is a gradual rollout available?
- **[55] Rollbacks:** can you return to the previous release in one action? This
  only works if database migrations stay backward-compatible with the release
  before them, which is your job, not the platform's.
- **[71] TLS:** does the platform terminate HTTPS and send HSTS for you?
- **[74] WAF** and **[75] DDoS protection:** what is included on your plan, and
  what needs switching on?
- **[32] Replication** and **[85] Failover:** does your managed database replicate
  storage, and what does failover cover on your plan? Both are usually the
  provider's job and both usually depend on the tier you pay for, so read the plan
  rather than assuming.
- **[54] Rolling deployments:** the same mechanism as [53]; check it is available.
- **[72] Encryption at rest:** managed storage is normally encrypted. On top of
  that, encrypt at application level anything you hold on someone else's behalf,
  such as third-party tokens or customer API keys.
- **[95] Network partitions:** handled inside a managed provider. If you run your
  own nodes, it is yours.
- **[99] HTTP/2 and HTTP/3** and **[107] Build caching:** usually automatic; check.

Anything on that list your platform does **not** do is not Tier C. It moves to
Tier A or B and you build it.

---

## Tier D: does not apply to this architecture

An item is Tier D only with a reason written down. "We do not need it" is not a
reason; "there is no cluster, because this runs as functions" is.

Decide each of these against your architecture, and record the reason:

- **[7] Docker**, **[8] Kubernetes**, **[9] Service discovery**, **[105] Terraform**
  and **[106] Helm charts:** these apply if you run your own infrastructure, and
  do not if you deploy to a fully managed platform.
- **[30] Sharding:** one database usually scales far past the need. Read replicas
  ([29]) and partitioning ([31]) come first; reach for sharding only when those
  are exhausted.
- **[33] Leader election:** the real requirement is usually "only one scheduled run
  at a time", which an advisory lock ([38]) solves without it.
- **[34] CAP theorem:** with a single primary database this is not a live choice.
  It becomes one with multi-region writes.
- **[86] Multi-region deployment:** one region co-located with the database ([91])
  is right until you have a measured global latency target.
- **[87] Chaos engineering:** at small scale the version that pays for itself is
  rehearsing the restore and testing a rollback.
- **[100] gRPC:** applies if you run service-to-service traffic at volume.
- **[57] Liveness and readiness probes:** an orchestrator concept. Without one,
  the equivalent is your health check ([56]).
- **[98] TCP vs UDP:** not an application-level choice on a managed platform;
  real-time voice and video transport is handled by whichever service provides it.
- **[104] Infrastructure as code:** full provisioning tools are Tier D on a managed
  platform, but the light version is not: commit your platform config file, your
  migrations and `.env.example` to the repository.

Whatever you put in D, write the reason beside it. The list exists so that when
someone proposes one of these later, the answer is already recorded.


## Recording it in a project

Add to the project CLAUDE.md:

```markdown
## Production readiness
Backend: [yes → Tier A applies / no → Tier C only]. Triggers (/production-readiness):
- [ ] B1 Payments / money             - [ ] B6 Native or mobile apps
- [ ] B2 Webhooks / third-party APIs  - [ ] B7 User-supplied URLs or files
- [ ] B3 Background / cron work       - [ ] B8 Real traffic / paying customers
- [ ] B4 Multi-tenant / shared edits  - [ ] B9 OAuth / JWT auth
- [ ] B5 Realtime / streaming
Function region: [..] = DB region: [..] · RPO / RTO: [..] · Alerts go to: [..]
```


---

## About this copy

This is a host-neutral rewrite. The author's own version of this skill is written
around one platform, because that is the platform they deploy to, and a skill that
assumes your host is worse than useless to you. The method here is the same one.
What was taken out is a set of choices that were theirs to make and are yours to
make differently: detect what your project actually runs on, then apply it.
