---
name: plan-do
description: Use when you have a written implementation plan to execute in a separate session with review checkpoints
source: https://github.com/obra/superpowers
license: MIT (c) 2025 Jesse Vincent
modified: identity and platform names removed; see the source link
---

# Executing Plans

## Overview

Load plan, review critically, execute all tasks, report when complete.

**Announce at start:** "I'm using the executing-plans skill to implement this plan."

**Note:** Tell your human partner that Superpowers works much better with access to subagents (Claude Code, Codex CLI, Codex App, Copilot CLI, and Gemini CLI all qualify; see the per-platform tool refs in `../using-superpowers/references/`). If subagents are available, use /parallel-agents instead of this skill.

## The Process

### Step 1: Load and Review Plan
1. Ensure an isolated workspace: use /worktree to create one or verify the existing one
2. Read plan file
3. Review critically - identify any questions or concerns about the plan
4. If concerns: Raise them with your human partner before starting
5. If no concerns: Create todos for the plan items and proceed

### Step 2: Execute Tasks

For each task:
1. Mark as in_progress
2. Follow each step exactly (plan has bite-sized steps)
3. Run verifications as specified
4. Mark as completed

### Step 3: Complete Development

After all tasks complete and verified:
- Announce: "I'm using the finishing-a-development-branch skill to complete this work."
- **REQUIRED SUB-SKILL:** Use /land-and-deploy
- Follow that skill to verify tests, present options, execute choice

## Inline Execution Discipline

When you run the plan yourself (no implementer subagent per task), keep
what fresh subagents and per-task reviewers would have bought, by other
means: the task text is the spec, a ledger file is your memory, TDD is the
per-task gate, and one fresh reviewer at the end is the second pair of eyes.

### Keep a ledger, not only todos

Conversation memory does not survive compaction. An executor that loses its
place re-implements tasks whose commits already exist.

- Keep one ledger per plan in a git-ignored scratch file, for example
  `.superpowers/sdd/<plan-basename>/progress.md` (the same place
  /parallel-agents uses, so a plan can switch executor mid-flight). Check
  the directory is ignored first; if it is not, use the session scratchpad.
- First line names the plan: `# ledger, plan: <plan file path>`. A ledger
  that names a different plan belongs to another plan: leave it alone.
- One line per finished task, written in the same step as its commit:
  `Task <N>: complete (commits <base7>..<head7>, tests: <command> exit 0, <last summary line>)`.
- On resume, tasks with a `complete` line are done. Trust the ledger and
  `git log` over your own recollection; resume at the first task without one.

### Pick up the task cleanly

- Before Task 1, read the plan once, note its Global Constraints, and read
  the spec it names. The spec is the authority; the plan argues from it.
- **Pre-flight scan:** for every task that consumes what an earlier task
  produces (the Interfaces blocks), write one ledger row: the two tasks,
  produced vs consumed, and what you found. No shared interfaces: one line,
  `Pre-flight: no shared interfaces`. Rule on any conflict before starting.
- Load /tdd before Task 1. It governs every step.
- Record the commit before each task starts (`BASE`). Review ranges are cut
  from it, never from `HEAD~1`, which drops all but the last commit.
- Re-read the task's own text each time, even if you remember it. You
  remember a summary; the text has the exact values.
- Next task: the plan's order, or if the plan carries ids, priorities and
  dependencies, the selection rule in /planning-and-task-breakdown
  (finish started work first, then highest priority, fewest dependencies,
  lowest id).

### Rulings, not stalls

Each step with a command has an expected output. Compare and take one of
three branches:

- **Matches:** next step.
- **The code is wrong:** use /investigate. Fix the cause, never patch the
  symptom to make the output match.
- **The plan is wrong** (contradicts the spec, an interface does not match,
  a command cannot work): make the smallest change that satisfies the spec
  and ledger it as `Task <N>: Ruling: <what you decided>, because <why>, cost if wrong: <cost>`.
  Deviating from the plan without a ledgered ruling is a decision made in
  secret.

Only four things stop a running plan and go to the person: an irreversible
or destructive operation; a security-sensitive action; a side effect
outside the workspace that norms say you ask about first (a publish, a
store release, a payment, a production migration not covered by standing
rules); and a plan so broken that every path forward is a guess. Everything
else is a ruling you make and record. (The "When to Stop" list below still
applies to those four; for your team this matches the standing rule to decide
rather than route tasks to the-owner.)

### The completion contract

Before a task's ledger line, all of these are true, with evidence from this
session, not inferred from the diff looking right:

- Every test the task names exists, ran, and you read the output.
- The final test run for the task passed (/verify-done governs the claim).
- Every expected output in the task was compared against real output.
- Every deviation has a `Ruling:` line.

Redirect long test output to a file and read its tail; everything printed
stays in your context for the rest of the session.

### Final whole-branch review

After the last task, first run any checks the plan lists after its final
task (closing sections are in no task's text). Then:

- **With a subagent tool:** dispatch one reviewer on the most capable model,
  with /code-review's [code-reviewer.md](../code-review/code-reviewer.md),
  the plan and spec paths, the plan's Review Focus list word for word, and a
  pointer to the ledger's `Ruling:` lines. Set the model explicitly. Do not
  replace this with your own read of the diff.
- **Without one:** perform that review yourself as a separate pass, ledger
  `Final review: self-review (no subagent tool)`, and say so in the report.

Sort the findings before acting. Re-grade each by its effect on a real
user, not by whether the spec named the trigger. Critical and Important go
into ONE fix pass: for each, a test that reproduces it fails first, then
passes, then the whole suite is green; ledger `Final: fixed <finding>, <test> RED to GREEN, suite <N>/<N>`.
Minor goes to the ledger as `Final: minor (deferred): <one line>`. Every
"Declined to judge" line from the reviewer is a ruling you make and ledger.
There is no second fix pass and no re-review dispatch.

### The report

Collect every `Ruling:` line into the final message under "Rulings I made",
in order, each with its cost if wrong, and every deferred minor under
"Deferred minors". Both lists are complete. They are the only place the
decisions you took on the person's behalf reach them. Then delete this
plan's scratch workspace (git history is the record now) and go to Step 3.

### Common rationalizations

| Excuse | Reality |
|---|---|
| "I remember what Task N says" | You remember a summary. Read the task text. |
| "The plan's code is right, skip watching the test fail" | A test you never saw fail proves nothing. |
| "The plan is wrong here, I'll just do the right thing" | Do it, and ledger the ruling. |
| "I'll write the ledger lines after a few tasks" | Compaction does not wait. One line per task, with the commit. |
| "Let me check in before the next task" | Only the four stops stop you. |
| "I read my own diff, the final reviewer is redundant" | Same author, same blind spots. |
| "The reviewer said Minor, so it's Minor" | Grade what the user gets. Re-grade, then gate. |
| "The fix is obvious, no failing test needed" | The failing test is the only proof the finding was real and is gone. |
| "I'll fix the minors too while I'm in there" | Ledger them. Fixing unasked polish costs time nobody approved. |

## When to Stop and Ask for Help

**STOP executing immediately when:**
- Hit a blocker (missing dependency, test fails, instruction unclear)
- Plan has critical gaps preventing starting
- You don't understand an instruction
- Verification fails repeatedly

**Ask for clarification rather than guessing.**

## When to Revisit Earlier Steps

**Return to Review (Step 1) when:**
- Partner updates the plan based on your feedback
- Fundamental approach needs rethinking

**Don't force through blockers** - stop and ask.

## Remember
- Review plan critically first
- Follow plan steps exactly
- Don't skip verifications
- Reference skills when plan says to
- Stop when blocked, don't guess
- Never start implementation on main/master branch without explicit user consent
  (your team repos: the global Git Hygiene rule "work on main, push to main" is that consent. Several sessions share the checkout, so stage by explicit path.)
- Keep the ledger; make rulings, record them, report them

---
*Source: adapted from [obra/superpowers](https://github.com/obra/superpowers) (MIT License, © 2025 Jesse Vincent) for your team skill library. Inline execution discipline (ledger, rulings, completion contract, final review) updated from superpowers 2026-12, without its scripts.*


---

## Source, licence and changes

Original: https://github.com/obra/superpowers
Licence: MIT (c) 2025 Jesse Vincent

**This copy has been modified from the original.** Identity, client and project
names, email addresses, machine paths and platform names were removed or replaced
with the role they play, and house rules may have been added to the method over time.
For the canonical version, use the link above.

The full licence text ships as `LICENSES/MIT.txt` in the repository this file was
published in.
