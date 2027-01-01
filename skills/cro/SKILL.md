---
name: cro
version: 1.0.0
description: |
  Conversion rate optimisation for any page or flow, ours or a client's: page audits, lead and quote forms, signup,
  onboarding and activation, popups and modals, paywalls and upgrade screens, the pricing page, and A/B testing
  (hypothesis, sample size rule of thumb, test hygiene). Diagnoses before it changes anything, never invents social
  proof, and works with the 20 UX laws and 10 UI states in the global CLAUDE.md. Triggers: "CRO", "conversion rate",
  "why isn't this converting", "improve this page", "form drop-off", "signup flow", "onboarding", "activation",
  "popup", "exit intent", "paywall", "upgrade screen", "pricing page", "A/B test", "is this result real".
source: https://github.com/coreyhaines31/marketingskills
license: MIT (c) Corey Haines
modified: identity and platform names removed; see the source link
---

# CRO: make more of the right people take the next step

> **STORIFY is a must here (2026-12-23).** Read `~/.claude/skills/storify/SKILL.md` and fill the story line first: Someone, Tension, Obstacle, Risk, Intervention, Future You. In this skill: before testing buttons, find the missing letter on the page.

This skill diagnoses and fixes conversion on an existing page or flow. It answers "what do we change first, and how
do we know it worked?"

## Where this sits

| Need | Use |
|---|---|
| Building a new landing page or marketing site from scratch (intake, structure, visual system) | `/landing-page-design` |
| Fixing or testing an existing page, form, signup, onboarding, popup, paywall or pricing page | **this skill** |
| The offer itself, pricing strategy, persuasion principles, copy frameworks and edit sweeps | `/offers-and-psychology` |
| Running a standing experiments programme across the funnel (backlog, cadence, ICE, playbook) | `growth-agent` |
| Referrals, lead magnets, loops, launches | `/growth-loops` |
| App Store and Google Play listing conversion | `/aso` |
| Tracking setup and reporting | `analytics-agent`, `marketing:performance-report` |

## Rules that override everything below

1. **Global CLAUDE.md first.** Every recommendation must respect the 20 UX laws (name the law when you flag
   something, e.g. "Hick's law: five plan cards") and the 10 UI states (empty, loading, error, no internet, slow
   network, no results, permission denied, session expired, form validation, success). A CRO fix that breaks a state
   is not a fix.
2. **Never invent social proof.** No made up reviews, testimonials, logos, user counts, ratings, "trusted by" lines
   or case results. If proof is missing, write `[NEED: real proof, e.g. client quote with name and permission]` and
   flag it as a gap. Never ship the placeholder.
3. **Never fake urgency or scarcity.** No resetting timers, no "only 3 spots left" that is not true, no guilt-trip
   decline links ("No, I don't want more clients"). Real deadlines and real capacity only.
4. **Portals follow their own design system.** The admin, client and talent portals use the soft portal system
   (`your-app`, rail nav, pill buttons, both themes), the "titles, not descriptions" rule and
   `.app-action` instead of arrow links. CRO advice for a portal changes flow, order, defaults and copy inside that
   system; it never imports marketing page patterns (hero, logo strip, popups) into a portal.
5. **your team copy rules.** Sentence case, short copy, no em or en dashes, no arrow links as click cues, founder is
   the-owner. Never share your team's own business metrics in public copy. Prices on your-team.com come only from the
   pricing data (Knowledge > Pricing, `services`), never typed into a page.
6. **Judge by the real outcome.** For your team a lead becomes a client only after the first payment. A change that
   lifts form fills but lowers paid conversion or retention is a loss.

## Phase 1: Intake (ask once, in one batch, only what is missing)

1. Page or flow type and its ONE primary conversion (quote request, signup, first payment, upgrade, subscribe).
2. Traffic source and intent (paid, search, social, email, referral, in-app) and what visitors already know.
3. Current numbers: visits, conversion rate, drop-off by step, device split. If none exist, say findings are
   hypotheses and add the tracking from Phase 7.
4. What happens after this step (the next screen, the follow-up, who reads the submission).
5. What has been tried, and any research (recordings, heatmaps, support questions, sales call notes).

If the user cannot answer, assume, state the assumption in one line, and carry on.

## Phase 2: Page audit, in order of impact

Work top down. Stop and fix the highest gap before polishing lower ones.

1. **Value clarity (5 second test).** Can a cold visitor say what this is, what they get and where to act? Run the
   three answers test on the screen alone: What is it? What do I get? Where do I act? Quote the words that answer
   each. A missing answer is gap number one.
2. **Headline.** Outcome for this audience, specific, matches the ad or link that brought them (message match).
3. **Primary CTA.** One filled button per screen job (Von Restorff, Hick's law). Label is verb plus what they get
   ("Get my quote", "Start the brief"), never "Submit" or "Learn more". Visible in the first phone screen.
4. **Visual hierarchy.** At 375px, before scrolling: the promise, one real proof point and the primary action are
   all visible. Scannable headings; images support the message.
5. **Proof.** Real, attributed, specific, placed beside the claim it supports and near the CTA. Missing proof is a
   finding, not a writing task.
6. **Objections.** Price or value, "will it work for me", effort to start, "what if it does not work". Answer them in
   an FAQ, a how-it-works, a guarantee or process transparency. Move the FAQ up for high friction offers.
7. **Friction.** Field count, unclear next step, competing exits, slow load (Doherty threshold: respond within 400ms),
   layout shift, broken mobile.

### Simplify a busy screen: count before and after

| Count | Include |
|---|---|
| Words on screen | Every visible word incl. buttons, labels, placeholders, words in images (not logos) |
| Filled buttons | Solid, high contrast buttons. One job usually means one |
| Other exits | Nav items, secondary buttons, text links, social icons |
| Steps before the result | Screens, form steps or clicks between arriving and getting what was promised |

Report both versions in a table. Counts make "simpler" checkable; they are not a quota. Keep facts, prices from data,
warnings and required disclosures even when they cost words, and say why if a count goes up.

### Page type notes

- **Homepage:** cold visitors; quick path to the most common action; serve "ready now" and "still looking".
- **Landing page:** one message, one CTA, nav removed or reduced, the whole argument on one page.
- **Service or capability page:** connect what we do to the business outcome, show real work, clear path to a brief.
- **Blog or resource:** contextual inline CTA at natural stopping points, matched to the topic.

## Phase 3: Forms (lead, contact, quote, brief)

Rule of thumb, not your team result: every extra field costs completions; around 3 fields is the baseline, 4 to 6
often loses 10 to 25 percent, 7 or more can lose a quarter to half. For each field ask: do we need it before we can
help, can we infer it, can we ask later?

- **Email:** one field, no confirm field, inline format check, typo hint (gmial.com), `type="email"`.
- **Name:** one "Name" field unless personalisation truly needs the split.
- **Phone:** optional unless we really call; if required, say why; accept spaces and formats (Postel's law).
- **Company:** infer from the email domain where possible.
- **Free text:** optional, expands on focus, a short prompt of what helps us ("What do you need done?").
- **Choices:** radio buttons under 5 options, searchable select above that, an "Other" with a text field.
- **Layout:** single column; easy fields first, sensitive last; labels always visible above fields, placeholders only
  as examples (recognition over recall); 44px targets; 16px input font on mobile (no iOS zoom).
- **Multi-step** when there are more than 5 or 6 fields or branching: progress ("Step 2 of 3", goal-gradient), one
  topic per step, back navigation, progress saved on refresh. Start with the lowest barrier step.
- **Validation (UI state 9):** on blur, not on every keystroke; message next to the field, linked with
  `aria-describedby`, specific and fixable ("Enter an email like you@example.com"); never clear what they typed; on
  submit, focus the first error and summarise if several.
- **Submit:** label says what happens; disabled with a loading state while sending; success state says what happens
  next and when (UI state 10, peak-end rule). Expected response time near the button.
- **Trust near the form:** privacy line, response time, one real proof point. No fake badges.
- **Enrichment:** never make a valid submission wait on, or fail because of, a lookup. Save first, enrich after.

## Phase 4: Signup and account creation

- **Minimum to start:** email (or SSO) and a password or magic link. Name only if used right away. Company, role,
  team size, phone: defer to onboarding or progressive profiling.
- **Value before commitment:** show or let them try something before the account where possible.
- **SSO:** offer the providers the audience uses (business: Google, Microsoft; consumer apps: Apple, Google), clearly
  separated from the email form.
- **Password:** show toggle, requirements visible upfront and ticking live, paste allowed, strength meter over rigid
  rules.
- **Uncertainty:** say how long it takes and what happens next; no hidden steps.
- **Errors:** "Email already registered" plus a sign in or reset path; never wipe the form.
- **Verification:** delay until needed where safe; let them explore while waiting; easy resend; change email option.
- **Before delivering:** every required field traces to data needed at signup, the mobile flow and post-submit step
  were reviewed, and any drop-off claim has numbers behind it or is labelled a hypothesis.

## Phase 5: Onboarding and activation

1. **Define activation first.** The early action that predicts a business keeps going (for your team client: brief
   sent and first payment made; for a product, the first real outcome). Measure it on full cohorts with a fixed early
   window and a later retention check; a correlation is a hypothesis until a later cohort confirms it.
2. **Minimum path to value.** List every step between signup and that outcome (screens, fields, clicks, permissions,
   empty states). Cut, defer, prefill or make skippable anything not needed now. Rebuild in value first order, measure,
   repeat. Rule of thumb: most trial abandonment happens within the first session or day, so the margin is one visit.
3. **One goal per session.** Do, don't show. Default to no product tour: an actionable empty state (UI state 1: why it
   is empty plus the one action that fills it), one dismissible in-context prompt, and a short checklist.
4. **Checklist:** 3 to 7 items, ordered by value, starts with a quick win, progress from real completed actions,
   dismissible, a proportionate celebration at the end (peak-end rule).
5. **Tours only on evidence** that a specific step is failing, kept to 3 to 5 steps, dismissible, never repeated for
   returning users, kept only if activation improves.
6. **Why a step is not happening:** Fogg model, Motivation x Ability x Prompt. Raise the missing one. Add boosters
   (templates, prefilled data, quick wins), remove blockers (required fields, dead ends).
7. **Stalled users:** reach out only for a real reason (a step they started and left, something we need from them),
   spaced, specific, from a person where the account warrants it. No generic "just checking in". Point to
   `marketing:email-sequence` for the emails.
8. **your team surfaces:** client onboarding on app.your-team.com uses simple SVG or CSS symbol animation, never 3D or
   video; it follows the portal design system.

## Phase 6: Popups, modals, slide-ins, banners

Ask first whether an interruption is needed at all. Inline CTAs and click-triggered modals beat timed popups for most
service businesses.

| Trigger | Use | Note |
|---|---|---|
| Click-triggered | Lead magnet, brief, download | Best; the visitor asked for it |
| Scroll depth 25 to 50 percent | Long content | Shows engagement |
| Time on page 30 to 60 s | General | Never 5 seconds |
| Exit intent (desktop) | Last useful offer | No mobile equivalent; skip or use a gentle bottom slide-in |
| Page count or behaviour | Comparing, pricing visits | High intent segments |

- **Respect:** visible close button (large enough to tap), click outside and Esc close it, a polite decline ("No
  thanks"), never a guilt-trip line. Once per session at most, remember dismissals for 7 to 30 days, exclude converted
  users, exclude checkout and form flows.
- **Mobile:** no full-screen interstitials before content (search penalty and bad UX); bottom sheet or slide-in.
- **Accessibility:** focus moves into the modal and is trapped while open, Esc closes, focus returns to the trigger,
  screen reader label, contrast checked in both themes.
- **Copy:** benefit headline, what they get and how often, one field where possible, first-person specific CTA
  ("Send me the kit").
- **Privacy:** consent language, privacy link, no pre-ticked opt-ins.
- **Several popups:** write conflict rules so two never stack.
- Rule of thumb benchmarks: email popups convert low single digits of impressions; click-triggered converts far
  higher because it is self-selected.

## Phase 7: Paywalls and upgrade screens (apps, subscriptions)

Relevant to your team native apps (subscriptions on iOS and Android) and any client app.

- **Value before the ask.** Show the paywall after a value moment (a first personalised result, the first finished
  task), never on first launch with nothing to point at.
- **Trigger points:** feature gate (explain, preview, path to unlock, way to continue), usage limit (show the limit,
  never block abruptly, offer an alternative like deleting an item), trial ending (warnings at 7, 3 and 1 day, what
  changes, what they achieved), time based (gentle, dismissible).
- **Screen parts:** headline about what they get, value preview, plan comparison with the current plan marked, price
  with billing period clear, real proof only, a specific CTA, and a visible "Not now" or close.
- **Plans:** lead with the annual plan and its per month equivalent as supporting text while the billed amount stays
  clear; offer at most one shorter option; localise prices per storefront.
- **Trials:** schedule a reminder before a trial converts; surprise renewals drive refunds and one star reviews.
- **One abandon offer** at most, shown once, never a fake countdown.
- **Store review checklist:** price, period, trial length and "renews until cancelled" on screen; Terms and Privacy
  links; Restore purchases; visible close; trial reminder; `paywall_viewed`, `trial_started`,
  `subscription_started` events with the variant id.
- Native release rule: never cut an app store release for a paywall change unless the owner says so; prefer remote
  config or the web layer (the app loads app.your-team.com).
- Hand pricing decisions (plans, value metric, price points) to `/offers-and-psychology`.

## Phase 8: The pricing page

- **Clarity:** who each option is for in one line, what is in and out, what happens after you choose. A buyer decides
  in under 30 seconds.
- **Choice load:** three options or fewer visible at once (Hick's law), a recommended option marked, the rest behind
  "Compare all" (progressive disclosure).
- **Proof and risk:** real proof and the actual guarantee or terms near the CTA; an FAQ that answers price objections.
- **Transparency:** real numbers in page text, not in images, so people and AI assistants can read and quote them;
  `Offer` structured data where prices are public (hand to `/seo-audit`).
- **Paste test:** give the page text to a browsing AI and ask "what are the options and prices?" A miss is a finding.
- **your team:** your-team.com/pricing shows USD prices with a pick-and-add estimator fed by the pricing data. CRO changes
  the presentation, order and copy, never the numbers on the page by hand. Quotes beyond the estimator are per brief.
- Anchoring, decoys, charm vs round prices and tier design live in `/offers-and-psychology`.

## Phase 9: A/B testing

### Decide whether to test at all

Most small business sites cannot reach a valid sample. Work out the days needed first:

```
days = sample per variant x number of variants / (daily eligible visitors x share exposed)
```

Rule of thumb samples per variant (95 percent confidence two-sided, 80 percent power, relative lift):

| Baseline | 10% lift | 20% lift | 50% lift |
|---|---|---|---|
| 1% | 160k | 43k | 7.7k |
| 3% | 53k | 14k | 2.5k |
| 5% | 31k | 8.2k | 1.5k |
| 10% | 15k | 3.8k | 690 |

- Under 14 days: feasible. 30 to 60 days: only for high impact changes. Over 60 days: do not test. Ship the best
  practice version, annotate the change date, and compare before and after as directional evidence, labelled so.
- Each extra variant multiplies the sample (3 variants about 1.5x, 4 about 2x).
- If too slow: test a bigger change (larger lift), test upstream where traffic is higher, combine similar pages, or
  decide on qualitative evidence.

### Hypothesis (write it before building)

```
Because [observation or data],
we believe [change]
will cause [expected outcome]
for [audience].
We will know when [primary metric] moves by [minimum worth detecting].
Guardrails: [metrics that must not get worse].
```

### Test hygiene

- One meaningful change per test, bold enough to detect. Same variant for a returning visitor.
- Primary metric tied to the real outcome; secondary metrics to explain; guardrails (refunds, support load, paid
  conversion, unsubscribes) that stop the test if clearly worse.
- Pre-launch: hypothesis written, sample and duration set, tracking verified in every arm, each variant checked in
  both themes, at 375px and in all 10 UI states it touches.
- Run at least one full week (two business cycles for B2B), ideally under 4 to 8 weeks (novelty and outside events).
- No peeking and stopping early, no edits mid-test, no new traffic sources mid-test. Log outside changes (ads,
  emails, outages) with dates as confounds.
- Opt-in elements (a video, a calculator, chat): compare only visitors who reached the trigger point in both arms, or
  skip the test.
- Client-side tests can flicker and shift layout (CLS); prefer server-side or edge variants on our Next.js stack.

### Reading the result

1. Did it reach the planned sample? If not, it is preliminary.
2. Report the effect size and confidence interval, not only "significant". A p-value is not the chance the variant
   wins again.
3. Is the effect worth the change? Did guardrails hold? Do secondary metrics agree?
4. Segment findings (mobile vs desktop, new vs returning) that were not planned are exploratory; confirm in a new test.
5. No significant difference: say what range of effects the interval still allows; do not extend a finished test
   until it turns significant.
6. Document: hypothesis, variants with screenshots, sample, result with interval, decision, the reusable pattern.
   Hand the record to `growth-agent` for the experiments log.

## Output format

1. **Diagnosis:** page or flow, primary conversion, the three answers test, the biggest gap (with the UX law or UI
   state it breaks).
2. **Quick wins:** same-day changes.
3. **High impact changes:** bigger work, ranked.
4. **Test ideas:** each with a written hypothesis and a feasibility note from Phase 9 (days needed).
5. **Copy alternatives:** 2 to 3 options for headline and CTA with a one-line reason each.
6. **Proof gaps:** every `[NEED: ...]` the page needs before it can claim something.
7. **Tracking to add:** form start, each field completion, errors by field, submit attempts, success, step
   progression, popup view and close, paywall view, trial start.

For each finding: Issue, Impact, Fix, Priority.

## Quality gate before delivering

- [ ] Primary conversion named and tied to the real outcome (paid client, retained user)
- [ ] Biggest gap fixed first; each finding names the UX law or UI state involved
- [ ] No invented proof, numbers, logos or reviews; gaps marked `[NEED: ...]`
- [ ] No fake urgency or scarcity, no guilt-trip declines
- [ ] Every changed screen still handles its UI states and works at 375px and 390px in both themes
- [ ] Portal advice stays inside the portal design system
- [ ] Test ideas carry a feasibility estimate; underpowered tests are not proposed as tests
- [ ] No em or en dashes, sentence case, no arrow links

*(Adapted in part from coreyhaines31/marketingskills, MIT.)*


---

## Source, licence and changes

Original: https://github.com/coreyhaines31/marketingskills
Licence: MIT (c) Corey Haines

**This copy has been modified from the original.** Identity, client and project
names, email addresses, machine paths and platform names were removed or replaced
with the role they play, and house rules may have been added to the method over time.
For the canonical version, use the link above.

The full licence text ships as `LICENSES/MIT.txt` in the repository this file was
published in.
