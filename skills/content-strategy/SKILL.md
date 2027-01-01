---
name: content-strategy
version: 2.1.0
description: |
  Build a complete content strategy and production system for your team or any
  client. Covers audience definition, content pillars, platform strategy,
  30-day content calendar, repurposing system, and performance metrics.
  Works with content-agent for execution.
  Triggers: "content strategy", "content plan", "content calendar", "social
  strategy", "build content strategy", "content for [brand]"
triggers:
  - content strategy
  - content plan
  - content calendar
  - social strategy
  - build content strategy
  - content for
  - social media strategy
  - create content plan
allowed-tools:
  - Read
  - Write
  - Edit
  - Bash
  - AskUserQuestion
---

# /content-strategy — Complete Content Strategy Builder

> **STORIFY is a must here (2026-12-23).** Read `~/.claude/skills/storify/SKILL.md` and fill the story line first: Someone, Tension, Obstacle, Risk, Intervention, Future You. In this skill: write one master story first; every pillar and calendar row names the letter it tells.

Build a content strategy from audience research to publishing system.
Works for a single platform or a full multi-channel content operation.

## Preamble

```bash
TODAY=$(date +"%Y-%m-%d")
PROJECT_DIR=$(pwd)
BRAND_JSON="$PROJECT_DIR/.claude/brand.json"

echo "📅 Strategy date: $TODAY"
echo "🎨 Brand context: $([ -f "$BRAND_JSON" ] && echo "FOUND" || echo "not found — will gather inline")"
```

---

## Phase 1 — Strategy Brief

Gather everything needed before building the strategy:

Questions to ask:
1. **Who is the brand / business?** (if not from project context)
2. **What is the PRIMARY goal of content?** Options: `Build brand awareness` | `Generate leads / sales` | `Educate audience` | `Retain existing customers` | `All of the above`
3. **Which platforms are in scope?** (select all that apply) Options: `Instagram` | `LinkedIn` | `Twitter/X` | `TikTok` | `YouTube` | `Website/Blog` | `Email newsletter` | `Other`
4. **What's the content budget / capacity?** Options: `DIY (just AI)` | `AI + 1 person` | `AI + small team` | `Full team / agency`
5. **Any existing content to audit?** (URL or description)
6. **Competitors or brands to benchmark against?** (3 examples)
7. **Any content formats to avoid?** (e.g. "no video right now")
8. **What do buyers ask before buying?** Sales call objections, repeated
   support questions, and the exact words customers use for their problem.
   Their words become hooks, titles and keywords.

Read `brand.json` if available for:
- Voice DNA (tone of content)
- Audience (target demographic)
- Positioning (what the brand owns)

---

## Phase 2 — Audience Research

Build a precise audience profile. Vague audiences produce generic content.

### 2a — Primary Audience Profile

```
AUDIENCE SEGMENT: [Name it — e.g., "Founder Faisal"]

Demographics:
  Age range:      [e.g., 28–42]
  Location:       [e.g., UK, US tier-2 cities]
  Role/title:     [e.g., Founder, Solo operator, Marketing manager]
  Business stage: [e.g., Pre-revenue, 1-5 employees, Series A]

Psychographics:
  Primary goal:   [What they're trying to achieve]
  Biggest fear:   [What keeps them up at night]
  Dream outcome:  [What success looks like to them]
  Core frustration: [What's currently blocking them]

Content behaviour:
  Where they scroll: [Instagram feed? LinkedIn morning commute?]
  What they search:  [Keywords they use]
  Who they follow:   [3 accounts/voices they trust]
  What they share:   [What content earns a re-share from them]

Content mindset:
  When do they find content? [morning routine, after work, during lunch]
  How long do they engage?   [10-second scroll or 10-minute read?]
  What makes them follow?    [What earns a follow vs just a like]
```

### 2b — Secondary Audiences (if multiple)

Repeat the profile for each additional segment.
Primary audience = 70% of content.
Secondary = 30%.

Never try to speak to everyone — it means speaking to no one.

---

## Phase 3 — Content Pillars

Define 5–6 content pillars. Each pillar:
- Maps to an audience interest AND a brand expertise
- Can generate content consistently (not a one-time topic)
- Builds brand authority in a specific area

### Pillar definition template:

```
PILLAR [N]: [PILLAR NAME]

What it's about:  [1 sentence]
Why it works:     [What audience need it serves]
                  [What brand authority it builds]
Content types:    [List of formats that fit this pillar]
Example topics:   [3–5 specific content ideas for this pillar]
```

### Pillar balance guidelines:

| Pillar type | % of total content | Purpose |
|---|---|---|
| Education (how-to, tips, lessons) | 40% | Builds authority, earns trust |
| Inspiration (success, possibility) | 20% | Emotional engagement, shares |
| Social proof (results, case studies) | 20% | Converts consideration → trust |
| Behind-the-scenes / culture | 10% | Humanises brand, builds connection |
| Direct promotion (offers, CTAs) | 10% | Drives action |

Never exceed 10% direct promotion — even 10% feels promotional if the
other 90% isn't delivering value first.

### B2B: post like a platform, not a portfolio

For B2B brands (your team and clients) the feed shows the whole business, not only finished work (after Ramp, 2026-12-20): Teach (answers to buyer questions), Proof (real projects), How it works (the product or service shown working), Signals (a newsroom built on the brand's own real data: reports, one big number with one meaning; never invented figures, never the brand's own reach), People (team, talent, founder view, hiring), Moments (launches with their own character, offers). Sales runs as one clear action at the end of every post. your team version: docs/growth/2026-12-platform-content-plan.md in the your team repo. your team itself never shares its own business data (no lead, request, client or revenue counts, no data reports; the owner 2026-12-20): its Signals use named public sources or questions only. For a client, own data only when the client explicitly agrees.

---

### Show the pain (campaign method after Ramp, 2026-12-30)

1. Name one villain, a dull daily task the buyer hates, and show a person doing it by hand beside the easy way.
2. Or put the dull topic inside a ritual everyone knows (a funeral, a contest, a show), with a straight face.
3. Plan a week, not a post: teaser, live moment, clips, replies within days, recap.
4. Lead with the question the customer is already asking, not the service name.
5. Write down what success means first. Views are not sales.
No budget is needed for the idea; never promise Ramp's reach. Full study: docs/growth/2026-12-30-ramp-breakdown.md in the your team repo.

## Phase 3B: Searchable, shareable, scored

Every piece must be **searchable** (captures existing demand), **shareable**
(creates demand), or both. Search compounds, so it is the foundation.

**Information-gain gate (searchable pieces):** read the current top results
for the query and write one sentence on what ours adds that none of them have
(a real project example, a named public source, a working template, a clear
opinion). No sentence, no piece.

Searchable types: use-case pages ([persona] + [job], e.g. "website for
dental clinics"), hub and spoke clusters (build the hub first, interlink the
spokes; most posts can live under /blog), template libraries for "[thing]
template" searches. Shareable types: thought leadership that names what
everyone feels, analysis of public data (named sources), case studies
(challenge, solution, result, lesson; client consent, real numbers only),
behind-the-scenes process. Link-earning rule of thumb: maintained statistics
roundups, glossaries, free tools and how-tos earn more links than long
"ultimate guides".

**Keywords by buyer stage:**

| Stage | Modifiers | Example for a services business |
|---|---|---|
| Awareness | what is, how to, guide | "how to brief a website project" |
| Consideration | best, vs, alternatives | "agency vs freelancer vs in-house" |
| Decision | pricing, reviews, process | "how website projects are priced" |
| Implementation | template, example, setup | "brand guidelines template" |

**Ideation sources:** keyword exports (cluster, stage, intent, quick wins,
gaps), call transcripts (questions, objections, exact phrases), surveys
(themes named by 30%+ are priority), forums (Reddit, Quora, niche
communities), competitor content (top posts, gaps, outdated pieces), and
sales or support input.

**Score each idea (1 to 10 per factor):** customer impact 40%, content-market
fit 30%, search potential 20%, resources 10%. Make the highest totals first.

**Calendar split (starting ratio, not a rule):** 60% searchable, 30%
shareable, 10% experimental formats or channels.

**Per-format discipline:** blog posts get 10 title options and about 5 edit
passes (structure, clarity, evidence, line edit, headline and SEO); a
long-form guide is the hub of its pillar; a podcast or webinar is planned
knowing it will be cut into clips, quotes and a recap; an email carries one
idea and several subject line options.

---

### Build taste from results, not from preference (always)

From a 2026-12-20 reel by @notmad42 and Naval's line that good taste is judgement refined through creation and criticism, especially criticism from free markets. What the team likes is a guess; the audience's response is the verdict.
- Plan at least two clearly different creative directions per pillar for the first month, inside the fixed brand core. New styles are welcome, AI made or not, as long as they are creative and not generic.
- Tag every post with its direction. Never cut a finished piece only because it feels weaker to the team.
- After a fair run (three posts or more), let saves, shares, follows and replies per view pick the direction to keep; evolve the winner, drop or rework the rest.
- Keep the maker close to the result: whoever made it sees how it did and carries that into the next piece.

## Phase 4 — Platform Strategy

For EACH platform in scope:

```
PLATFORM: [PLATFORM NAME]

Audience on this platform:
  Who's there:     [Demographic on THIS platform specifically]
  When they're on: [Morning commute? Evening scroll?]
  Mindset:         [Browsing for fun? Research mode?]

Content format:
  Primary:         [e.g., Carousel posts, Reels, Long-form text]
  Secondary:       [e.g., Stories, single image]
  Avoid:           [What doesn't perform on this platform]

Posting rhythm:
  Frequency:       [Times per week — be realistic]
  Best times:      [Day and time — based on platform data]
  Batch session:   [How often to batch-produce — weekly? bi-weekly?]

Tone adjustment:
  [How the brand voice adapts to this platform]
  LinkedIn: More professional, longer form, industry insight
  Instagram: Visual-first, personality, aspirational
  TikTok: Raw, conversational, trend-aware
  Twitter/X: Opinionated, concise, conversation-starting

Content-to-engagement ratio:
  Publishing: [N] posts/week
  Engagement: [N] minutes/day in comments + DMs (non-negotiable)
```

---

## Phase 5 — 30-Day Content Calendar

Build a 30-day calendar. Each entry:
```
Date | Platform | Pillar | Format | Topic | Hook (first line) | CTA
```

### Calendar template:

| Week | Day | Platform | Pillar | Format | Topic | Hook | CTA |
|---|---|---|---|---|---|---|---|
| 1 | Mon | Instagram | Education | Carousel | [topic] | [first line] | [CTA] |
| 1 | Wed | LinkedIn | Social proof | Text post | [topic] | [first line] | [CTA] |
| 1 | Fri | Both | Inspiration | Reel/Short | [topic] | [first line] | [CTA] |
[Continue for all 30 days]

### Hook formulas (use these to start posts — tested, high-engagement):

```
The counterintuitive:  "Most [profession] are getting X wrong."
The number:            "5 things nobody tells you about [topic]."
The confession:        "I used to [common mistake]. Here's what changed."
The outcome first:     "[Impressive result] in [timeframe]. Here's how."
The question:          "What if [desirable thing] was actually [simple]?"
The observation:       "[Surprising thing] I noticed after [timeframe/event]."
The hot take:          "[Popular belief]. Unpopular opinion: it's wrong."
```

Hook families to rotate (fill each with a specific fact, number or story):
curiosity ("I was wrong about [belief]"), story ("Last week, [unexpected
thing] happened"), value ("How to [outcome] without [pain]"), contrarian
("[Common advice] cost us [result]"; only with a real result, never your team
own business metrics).

**No AI tells** (readers scroll past generated-sounding posts): no "it's not
X, it's Y" reveals, no "No X, no Y, no Z" lists, no self-answered questions
("The result? ..."), no stock phrases ("unlock the power of", "next level",
"here's the thing"), no one-sentence-per-line broetry for a whole post, no
engagement bait ("Agree?", "Thoughts?"), no em dashes.

### Short-form video planning (reels, Shorts, TikTok)

Planning only; scripts and edit briefs go to /motion-design-videos and
video-agent, sound to sound-agent.
- **First 3 seconds**: visual hook, spoken hook and text overlay land together.
- **Structures**: problem, agitate, solution, CTA (15 to 30 s); list, one item
  every 5 to 8 s (30 to 60 s); tutorial, end result first, then steps.
- **Captions**: most video is watched muted; max 2 lines, 3 to 5 words a line.
- Plan one comment-keyword CTA per reel when a kit or resource is offered.

---

## Phase 6 — Content Production System

Define the workflow for creating and publishing content:

### 6a — Batching schedule

```
WEEKLY BATCH SESSION: [Day], [Duration]

Session agenda:
  - Review what performed last week (15 min)
  - Write copy for next week's posts (45 min)
  - Design/select visuals (30 min)
  - Schedule in [tool] (15 min)
  - Engage with comments from previous posts (15 min)
  Total: ~2 hours per week
```

### 6b — Content formats and specs

| Platform | Format | Specs | Tools |
|---|---|---|---|
| Instagram | Carousel | 1080x1080px, 9 slides max, PNG | Canva / Framer |
| Instagram | Reel | 1080x1920px, 15–60s | CapCut / phone |
| LinkedIn | Text post | 3000 char max, break every 2 lines | Native |
| LinkedIn | Article | 1000+ words, header image | Native |
| TikTok | Video | 1080x1920px, 15s–3min | CapCut |
| Blog | Long-form | 800–2000 words, SEO-optimised | Next.js CMS |
| Email | Newsletter | 600px wide, 3–5 sections | [Email tool] |

### 6c — Review and approval

```
AI produces draft → the owner reviews → the owner approves → Schedule
```

If the owner doesn't have time for daily review:
Batch review weekly. AI drafts 7 days of content in one session.
the owner reviews in 20 minutes. Schedules in advance.

### 6d — Repurposing matrix

```
ONE piece of long-form content →

Original:          Blog post / LinkedIn article (1000+ words)
Extract:           5 carousel slides
Quote graphics:    3 single-image quote cards
Short video:       1 Reel / TikTok (key insight, 30–60s)
Email:             One paragraph + link back
Tweet thread:      5–7 micro-insights from the article
```

One idea → 11 pieces. Produce once, distribute everywhere.

### 6e: Engagement rhythm (30 minutes a day)

Reply to every comment on our posts, leave 5 to 10 genuinely useful comments
on target accounts (new insight or a real question, never "great post"),
repost with added insight, and build relationships with 20 to 50 accounts in
the space before asking for any collaboration. Post timely commentary live;
schedule evergreen pieces.

### 6f: Lifecycle email and messaging in the plan

Content planning only: sequences, timing and copy are built with
marketing:email-sequence. Map which content feeds which email type:

| Group | Email types |
|---|---|
| Onboarding | welcome, first key step reminder, invite a teammate |
| Retention | usage or progress report, proactive support, review ask (max once per 6 months), referral invite |
| Billing | renewal reminder, failed payment, cancellation survey |
| Win-back | lapsed client, expired trial |
| Campaign | monthly roundup, product or service update, seasonal note |

One email, one job; value before the ask; one CTA. Business cold email is
OFF by decision (/cold-email is method only).

**SMS and WhatsApp (short note):** only for messages that gain from
immediacy and only to people who opted in: reminders, time-critical updates,
replies. Name the brand in every message, one action, stay inside 160
characters, honour STOP. WhatsApp outside the 24-hour window needs an
approved template and Meta does not deliver marketing templates to US
numbers. Anything that can wait a day goes by email.

---

## Phase 7 — KPIs and Measurement

### 7a — Platform-specific KPIs

| Platform | Primary KPI | Secondary KPIs | Bad Metric |
|---|---|---|---|
| Instagram | Reach (not followers) | Saves, Profile visits | Likes alone |
| LinkedIn | Impressions | Click-through, Comments, DM requests | Connections |
| TikTok | Watch rate (>50%) | Followers gained, Shares | Views alone |
| YouTube | Watch time (hours) | Subscriber growth, CTR | Subscriber count |
| Blog | Organic traffic | Time on page, Conversions | Page views alone |
| Email | Click-through rate | Reply rate, Unsubscribes | Open rate alone |

### 7b — 30-60-90 day benchmarks

```
Day 30:  Consistency established. Brand voice defined and consistent.
         KPI baseline measured. First iteration of what's working.

Day 60:  Top-performing content formats identified. Calendar optimised
         around what gets engagement. First leads attributed to content.

Day 90:  Repurposing engine running. Content production systemised.
         Measurable business impact (leads, DMs, referrals, traffic).
```

**Engagement quality:** keep raw platform numbers, and review separately:
saves per 1,000 impressions and replies per 1,000 impressions after removing
spam, our own replies and obvious filler. Compare like with like (same
platform, format, organic or paid, post age). Missing access to a metric is
"unavailable", not zero.

### 7c — Weekly review process

```
Every Monday (15 minutes):
1. Open analytics dashboard
2. Note top 3 performing posts last week
3. Note bottom 3 performing posts last week
4. Identify pattern: what worked, why
5. Apply learnings to THIS week's content batch
```

---

## Phase 8 — Output Deliverables

Save to project folder:

```bash
mkdir -p "$PROJECT_DIR/.claude/content"

# Files to create:
# 1. Content strategy document
# 2. 30-day content calendar (CSV + markdown)
# 3. Platform-specific posting guides
# 4. Brand voice guide for content (extracted from brand.json)
```

Summary report:

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
CONTENT STRATEGY — [BRAND/PROJECT]
Built: [TODAY]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

PRIMARY AUDIENCE
  [Name of segment] — [2 line summary]

PLATFORMS IN SCOPE
  [List with posting frequency]

CONTENT PILLARS
  1. [Pillar name] — [brief]
  2. [Pillar name] — [brief]
  3. [Pillar name] — [brief]
  4. [Pillar name] — [brief]
  5. [Pillar name] — [brief]

30-DAY CALENDAR
  [N] posts planned across [N] platforms

PRODUCTION RHYTHM
  [Batching schedule]

PRIMARY KPIs
  [List with targets at 30/60/90 days]

DELIVERABLES SAVED
  ✅ content-strategy.md
  ✅ 30-day-calendar.md
  ✅ platform-guides.md
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## Quality Gates

- [ ] Audience profile is specific (a named persona with demographics)
- [ ] 5–6 pillars defined with specific example topics
- [ ] 30-day calendar has actual dates (not just Week 1/Week 2)
- [ ] Every calendar entry has a hook / opening line
- [ ] Platform strategy tailored to each platform (not copy-paste)
- [ ] Repurposing matrix defined
- [ ] KPIs named for each platform
- [ ] Production rhythm is realistic for stated capacity

---

## Edge Cases

**Client has no social presence at all:**
Start with ONE platform only. Win there before expanding.
Recommend: LinkedIn (B2B) or Instagram (B2C) as the starting channel.

**Client has existing content:**
Audit it first (what performed, what flopped, what's off-brand).
Strategy builds on what's working, replaces what isn't.

**Budget for content = zero:**
AI-only production plan. Focus on text-heavy formats (LinkedIn, Twitter/X)
which need no design budget. Save visual platforms for Phase 2.

**Highly regulated industry (finance, health, legal):**
Add compliance review step before any post goes live.
Flag: "All content must be reviewed by [qualified person] before publishing."

*(Adapted in part from coreyhaines31/marketingskills, MIT.)*
