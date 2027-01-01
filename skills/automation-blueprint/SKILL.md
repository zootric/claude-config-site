---
name: automation-blueprint
version: 2.0.0
description: |
  Design any automation workflow before building a single node. Creates a
  complete blueprint with trigger definition, full flow map, data mapping,
  error handling, success criteria, and API dependency analysis. Required
  before automation-agent builds anything in the automation platform or code.
  Triggers: "automation blueprint", "design automation", "plan automation",
  "map workflow", "automation design", "build automation for", "automate"
triggers:
  - automation blueprint
  - design automation
  - plan automation
  - map workflow
  - automation design
  - build automation for
  - automate this
  - workflow design
  - the automation platform blueprint
allowed-tools:
  - Read
  - Write
  - Edit
  - Bash
  - AskUserQuestion
---

> **Placeholders:** `YOUR_PROVIDER` stands for a product name that was
> removed. Fill it in before running any command below. A search or a check
> left unfilled will run, find nothing, and look like a pass.

# /automation-blueprint — Workflow Blueprint Designer

Design the complete automation before building a single node.
Building without a blueprint means rework. Map it first.

## Preamble

```bash
TODAY=$(date +"%Y-%m-%d")
PROJECT_DIR=$(pwd)

echo "📅 Blueprint date: $TODAY"
echo "📁 Project: $PROJECT_DIR"
echo "🔧 Platform: YOUR_PROVIDER (your-team.app.YOUR_PROVIDER.cloud)"
```

---

## Phase 1 — Automation Brief

Gather requirements in ONE call:

Questions to ask:
1. **What should this automation do?** (describe the goal in one sentence)
2. **What starts it?** Options: `Form/webhook submission` | `Schedule (cron)` | `New email received` | `Database change` | `Manual trigger` | `Another workflow` | `API call` | `Other`
3. **What does it output or produce?** (the end result — email sent, record created, notification, etc.)
4. **Which services/tools are involved?** (e.g., the database platform, Gmail, Slack, the docs workspace, the payment provider, etc.)
5. **How often does this run?** Options: `Triggered (real-time)` | `Every hour` | `Daily` | `Weekly` | `On demand`
6. **What happens if it fails?** (should the owner be notified? Should it retry?)
7. **Are there conditions or branches?** (e.g., "If X, do A. If not X, do B.")

---

## Phase 2 — Blueprint Document

Build the complete blueprint document:

### Header

```
AUTOMATION BLUEPRINT
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Name:        [AUTOMATION_NAME]
Project:     [PROJECT_NAME]
Built for:   [CLIENT_NAME or "Internal / your team"]
Platform:    YOUR_PROVIDER (your-team.app.YOUR_PROVIDER.cloud)
Date:        [TODAY]
Status:      Blueprint — pending review
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

PURPOSE
[One sentence. What problem does this solve?]
[One sentence. What's the measurable outcome when it works?]
```

### 2a — Trigger Definition

```
TRIGGER
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Type:         [Webhook / Schedule / Event / Manual]
Source:       [Specific service — e.g., "your team website contact form"]
Condition:    [When exactly it fires — e.g., "When form has type=inquiry"]
Data received:
  - [Field 1]: [type] — [description]
  - [Field 2]: [type] — [description]
  - [Field 3]: [type] — [description]

Schedule (if timed):
  Cron:       [expression — e.g., 0 9 * * 1-5]
  Plain text: [e.g., "Every weekday at 9:00 AM"]
  Timezone:   [e.g., Europe/London]
```

### 2b — Full Flow Map

Step-by-step, every single action in the workflow:

```
FLOW MAP
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

STEP 1 — [TRIGGER]
  Type:     Trigger
  Action:   [Describe what starts the workflow]
  Output:   [What data is available after this step]
  Node:     [YOUR_PROVIDER node type — e.g., Webhook, Schedule Trigger]

STEP 2 — [VALIDATE / FILTER]
  Type:     Condition
  Check:    [What condition is validated]
  Pass:     → Continue to Step 3
  Fail:     → [What happens — stop, notify, or alternate branch]
  Node:     IF node / Switch node

STEP 3 — [MAIN ACTION]
  Type:     Action
  Service:  [API / service being called]
  Action:   [What it does — e.g., "Create record in YOUR_PROVIDER clients table"]
  Input:    [Data from previous steps used here]
  Output:   [What data this step returns]
  Node:     [YOUR_PROVIDER node — e.g., YOUR_PROVIDER, HTTP Request, Gmail]

[Continue for ALL steps]

STEP N — [NOTIFICATION / LOG]
  Type:     Action
  Service:  [e.g., Telegram, Slack, Email]
  Action:   [What notification is sent and to whom]
  Node:     [YOUR_PROVIDER node]

STEP N+1 — END
  Type:     Terminal
  Condition: All steps complete
  Log:      [What gets logged for tracking]
```

### 2c — Visual Flow (text diagram)

```
[TRIGGER]
     │
     ▼
[VALIDATE input]
     │
  ┌──┴──┐
  │     │
PASS   FAIL
  │      │
  ▼      ▼
[ACTION] [NOTIFY error]
  │      │
  ▼      └──▶ [END — error branch]
[SECONDARY ACTION]
  │
  ▼
[LOG result]
  │
  ▼
[NOTIFY success]
  │
  ▼
 END
```

Draw this accurately based on actual branches in the workflow.
Use `→`, `↓`, `└──▶` for flow arrows.

---

## Phase 3 — Data Mapping

For every data field that flows through the automation:

```
DATA MAP
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Input Data (from trigger):
  {{ $json.field_name }}    → [description] — [data type] — [validation rule]

Step 2 → Step 3 mapping:
  {{ $json.email }}         → YOUR_PROVIDER: contact_email (string, email format)
  {{ $json.name }}          → YOUR_PROVIDER: client_name (string, max 255 chars)
  {{ $json.message }}       → YOUR_PROVIDER: initial_message (text)
  {{ $now.toISO() }}        → YOUR_PROVIDER: created_at (timestamp)

Step 3 → Step 4 mapping:
  {{ $node["YOUR_PROVIDER"].json.id }}  → Email: record_id
  [etc.]

Computed values:
  [Any data that's calculated or transformed, not passed through]
```

Document every `{{ }}` expression that will appear in the workflow.
This is the most important part — data mapping errors are the #1 automation failure.

---

## Phase 4 — Error Handling

Every automation must handle failure gracefully:

```
ERROR HANDLING
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

GLOBAL SETTINGS
  On error:          [Continue / Stop / Retry]
  Retry count:       [1–3 retries]
  Retry interval:    [5 minutes]

STEP-BY-STEP ERROR HANDLING:

Step [N] — [API/Service]:
  Failure scenario:  [What can fail — API rate limit, invalid data, timeout]
  YOUR_PROVIDER handling:      [Error Trigger / Try-Catch / IF check on status]
  On error action:   [Notify the owner via Telegram | Log to YOUR_PROVIDER | Stop workflow]
  User impact:       [Does the user experience a failure? What do they see?]

[Repeat for every external API call]

CRITICAL FAILURE PROTOCOL
  If workflow fails after [N] retries:
  1. Log error to YOUR_PROVIDER error_logs table:
     { automation, step, error_message, timestamp, input_data }
  2. Send Telegram notification to the owner:
     "⚠️ [AUTOMATION_NAME] failed at Step [N]
      Error: [error_message]
      Data: [relevant fields]
      Timestamp: [time]"
  3. Do NOT send misleading success message to user
```

---

## Phase 5 — API Dependencies

List EVERY external API and service used:

```
API DEPENDENCIES
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

SERVICE 1: [Name]
  Used for:         [What this automation uses it for]
  Auth method:      [API key / OAuth / Service account]
  YOUR_PROVIDER credential:   [Name of credential in YOUR_PROVIDER]
  Rate limits:      [Calls/minute or calls/month if known]
  Cost:             [Free tier? Paid? Cost per call?]
  Fallback:         [What to do if this service is down]

SERVICE 2: [Name]
  Used for:         [What]
  Auth method:      [How]
  YOUR_PROVIDER credential:   [Name]
  Rate limits:      [Limit]
  Cost:             [Cost]
  Fallback:         [Fallback]

[Continue for all services]

CREDENTIALS NEEDED BEFORE BUILD:
  [ ] [Service 1] — [where to get it]
  [ ] [Service 2] — [where to get it]
```

---

## Phase 6 — Success Definition

How do we know this automation is working correctly?

```
SUCCESS CRITERIA
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

PRIMARY SUCCESS:
  [Measurable outcome that proves the automation worked]
  Example: "YOUR_PROVIDER record created within 3 seconds of form submission"

MONITORING:
  Log what:   [What data is logged on each run]
  Log where:  [YOUR_PROVIDER table name]
  Alert when: [Condition that triggers a notification to the owner]

TEST SCENARIOS:
  Happy path:    [Description of the perfect input / expected output]
  Edge case 1:   [What if X is missing — does it handle gracefully?]
  Edge case 2:   [What if the same webhook fires twice?]
  Failure path:  [What if API returns 500 — what does the owner see?]
```

---

## Phase 7 — Build Readiness Checklist

Before handing to automation-agent to build:

- [ ] All required credentials available in the automation platform
- [ ] Test webhook URL available (for testing before production)
- [ ] the database platform tables exist with correct schema (or schema defined)
- [ ] Email templates written (if email is used)
- [ ] Telegram bot token available (for notifications)
- [ ] Data map reviewed — every `{{ $json }}` expression documented
- [ ] Error logging table exists in the database platform (`automation_logs` or equivalent)
- [ ] Flow diagram reviewed and approved by the owner
- [ ] Edge cases documented

---

## Phase 8 — Save Blueprint

```bash
BLUEPRINT_DIR="$PROJECT_DIR/.claude/automations"
mkdir -p "$BLUEPRINT_DIR"
BLUEPRINT_FILE="$BLUEPRINT_DIR/[automation-name]-blueprint-[DATE].md"
echo "✅ Blueprint saved: $BLUEPRINT_FILE"
```

Confirm to the owner:
```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
✅ BLUEPRINT COMPLETE: [AUTOMATION_NAME]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

TRIGGER      [Trigger type + source]
STEPS        [N total steps]
SERVICES     [List of APIs used]
ERROR HANDLING [Retry count + notification method]

BUILD READY  [✅ Ready / ⚠️ Need: list what's missing]

⏭️ Next: Hand to automation-agent to build in YOUR_PROVIDER
         Credentials needed: [list]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## Quality Gates

- [ ] Every step in the flow map has a specific the automation platform node type
- [ ] Data map documents every `{{ $json }}` expression
- [ ] Every API dependency has auth method and rate limit documented
- [ ] Error handling defined for every external API call
- [ ] Success criteria is measurable (not "it should work")
- [ ] Test scenarios include at least: happy path + one failure path
- [ ] Blueprint saved before automation-agent begins build

---

## the automation platform Node Reference

Common node types for reference:

| Use Case | the automation platform Node |
|---|---|
| HTTP API call | HTTP Request |
| Schedule/cron | Schedule Trigger |
| Webhook/form | Webhook |
| the database platform DB | the database platform |
| Send email | Gmail / SendGrid / SMTP |
| Telegram notification | Telegram |
| Condition/branch | IF |
| Multiple branches | Switch |
| Run code | Code node |
| Wait/delay | Wait |
| Data transform | Set |
| Loop through items | Loop Over Items |
| Sub-workflow | Execute Workflow |
| Error notification | Error Trigger |
| Google Sheets | Google Sheets |
| Slack | Slack |
| OpenAI | OpenAI |

---

## Edge Cases

**Automation already partially built in the automation platform:**
Document what exists vs. what the blueprint specifies.
Note discrepancies — don't assume the existing build is correct.

**Complex branching (5+ branches):**
Draw the full diagram before writing prose.
If branching is very complex, consider splitting into multiple sub-workflows.

**Automation replaces a manual process:**
Document the old manual process first. Blueprint must cover all the
same cases the manual process handled, including edge cases.

**The automation is an AI agent team (conductor plus agents):**
Add to the flow map: the router (explicit name first, else model pick from
role lines), how one request groups into owned tasks, the shared brain search
tool every agent gets (miss and outage reported differently), and which hard
limits are enforced in code. Full checklist: automation-agent, AI AGENT TEAM
BUILDS.

**Third-party webhook reliability:**
If the trigger source (e.g., the payment provider, Typeform) occasionally misses webhooks,
add a scheduled catch-up automation that checks for missed records.

**GDPR / data handling:**
If automation processes personal data (name, email, phone):
- Document which data is stored vs. passed through
- Ensure data is not stored longer than needed
- Add data deletion workflow if required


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
