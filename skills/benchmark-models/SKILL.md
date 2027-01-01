---
name: benchmark-models
version: 1.0.0
description: |
  Compare multiple AI models on the same task. Run the same prompt against
  different Claude models (or other AI APIs) and compare output quality,
  latency, and cost. Use when choosing the right model for a specific task.
  Triggers: "compare models", "which model is better", "benchmark ai", "test models"
triggers:
  - compare models
  - which model is better
  - benchmark ai
  - test models
  - model comparison
  - best model for this
  - compare claude models
allowed-tools:
  - Bash
  - Read
  - Write
  - AskUserQuestion
  - WebSearch
  - Agent
---

# /benchmark-models — AI Model Comparison

Run the same task across multiple models. Compare quality, speed, cost. Choose the right tool.

## When to Run

- Deciding which Claude model to use for a new feature
- Evaluating if a cheaper/faster model is good enough for a specific task
- When model outputs feel inconsistent and you want to understand why

---

## Preamble

```bash
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🤖 MODEL BENCHMARK — $(date +%Y-%m-%d)"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
```

---

## Phase 1 — Define the Task

Ask the owner:
1. **What task to benchmark?** (e.g., "extract structured data from messy text", "write a React component", "classify customer feedback")
2. **Which models to compare?** Default options:
   - `claude-opus-4-7` — most capable, slower, higher cost
   - `claude-sonnet-4-6` — balanced (current default)
   - `claude-haiku-4-5-20251001` — fastest, lowest cost
3. **How to score?** Options: `Quality (manual)` | `Correctness (automated)` | `Speed` | `All three`

---

## Phase 2 — Current Model Costs (reference)

```
CLAUDE MODEL REFERENCE (as of August 2025)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
claude-opus-4-7:          Most capable. Slower. Highest cost.
claude-sonnet-4-6:        Balanced. Fast. Recommended default.
claude-haiku-4-5-20251001: Fastest. Cheapest. Good for simple tasks.
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## Phase 3 — Run Benchmark

Spawn a sub-agent for each model being tested:

```
For each model:
Agent(
  model: "[model-id]",
  description: "Benchmark run — [model]",
  prompt: "
    Task: [benchmark task]
    
    [Task-specific prompt]
    
    Return your answer only. No preamble.
  "
)
```

Note start/end time for each to calculate latency.

---

## Phase 4 — Score and Compare

For each model's output:

**Quality scoring (manual):**
Rate each output 1-5 on:
- Accuracy / correctness
- Completeness
- Clarity
- Following instructions

**Correctness (if automated):**
Run the output against a known-correct answer or test cases.

---

## Phase 5 — Results Table

```
MODEL BENCHMARK RESULTS
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Task: [description]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Model              Quality  Latency   Notes
─────────────────────────────────────────────────
claude-opus-4-7    [N]/5    [N]s      [observation]
claude-sonnet-4-6  [N]/5    [N]s      [observation]
claude-haiku-4-5   [N]/5    [N]s      [observation]
─────────────────────────────────────────────────
RECOMMENDED: [model]
REASON: [why this model is the best fit for this task]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

Save results to: `.claude/benchmarks/models-[task-slug]-[date].md`

---

## Quality Gates

- [ ] Task clearly defined
- [ ] All models run with identical prompts
- [ ] Outputs scored on same criteria
- [ ] Recommendation produced with reasoning
- [ ] Results saved

---

## Edge Cases

**One model clearly wins:** Still run all models. Show the gap. Document why.

**Task is too simple (all models score 5/5):** The task doesn't differentiate. Choose haiku for cost efficiency.

**Task is too complex (all models fail):** The issue isn't the model — it's the prompt or task definition. Debug the prompt before comparing models.
