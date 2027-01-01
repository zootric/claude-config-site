---
name: benchmark
version: 1.0.0
description: |
  Performance regression detection. Captures a baseline measurement, makes a
  change, re-measures, and computes the delta. Works for page load time, API
  response time, bundle size, Lighthouse scores, and custom metrics.
  Triggers: "benchmark", "performance test", "measure performance", "is this faster"
triggers:
  - benchmark
  - performance test
  - measure performance
  - is this faster
  - check performance
  - performance regression
  - did this slow things down
allowed-tools:
  - Bash
  - Read
  - Write
  - AskUserQuestion
  - mcp__Claude_in_Chrome__navigate
  - mcp__Claude_in_Chrome__read_page
  - mcp__Claude_in_Chrome__javascript_tool
  - mcp__Claude_in_Chrome__list_connected_browsers
  - mcp__Claude_in_Chrome__select_browser
---

# /benchmark — Performance Regression Detection

Measure before, change, measure after. Know if it got faster or slower.

## When to Run

- Before and after a performance optimisation
- When suspecting a recent change caused a slowdown
- Before shipping a feature that affects critical paths

---

## Preamble

```bash
TODAY=$(date +"%Y-%m-%d")
PROJECT=$(basename "$(pwd)")
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "BENCHMARK — $TODAY"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Project: $PROJECT"
```

---

## Phase 1 — Define What to Measure

Ask:
1. **What are we measuring?** Options: `Page load time` | `API response time` | `Bundle size` | `Lighthouse score` | `Custom metric`
2. **Which URL/endpoint?**
3. **Baseline or comparison?** Options: `Capture baseline only` | `Compare to previous baseline` | `Before/after (two measurements)`

---

## Phase 2 — Bundle Size Check

```bash
# Before build
npm run build 2>&1 | tail -20

# Bundle analysis
ls -lh .next/static/chunks/ 2>/dev/null | sort -k5 -rh | head -15
du -sh .next/ 2>/dev/null

# Check for large files
find .next/static/chunks -name "*.js" -exec du -h {} \; 2>/dev/null | sort -rh | head -10
```

---

## Phase 3 — Page Performance (via Browser)

```
list_connected_browsers → connect
navigate → [URL]
javascript_tool →
  const perf = performance.getEntriesByType('navigation')[0];
  const resources = performance.getEntriesByType('resource');
  return {
    domContentLoaded: perf.domContentLoadedEventEnd - perf.navigationStart,
    loadComplete: perf.loadEventEnd - perf.navigationStart,
    ttfb: perf.responseStart - perf.requestStart,
    resourceCount: resources.length,
    totalResourceSize: resources.reduce((sum, r) => sum + r.encodedBodySize, 0)
  };
```

---

## Phase 4 — API Response Time

```bash
# Time API endpoints
for i in 1 2 3 4 5; do
  curl -s -o /dev/null -w "%{time_total}" [API_URL] 2>/dev/null
  echo ""
done
```

Calculate: min, max, average, p95.

---

## Phase 5 — Record and Compare

Save benchmark to `.claude/benchmarks/[date]-[label].json`:

```json
{
  "date": "[DATE]",
  "label": "[baseline / after-change]",
  "url": "[URL]",
  "metrics": {
    "domContentLoaded": "[ms]",
    "loadComplete": "[ms]",
    "ttfb": "[ms]",
    "bundleSize": "[bytes]"
  }
}
```

If comparing two measurements:
```
BENCHMARK COMPARISON
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Metric              Before    After     Delta
─────────────────────────────────────────────────
DOM Content Loaded  [Nms]     [Nms]     [+/-N%]
Load Complete       [Nms]     [Nms]     [+/-N%]
TTFB                [Nms]     [Nms]     [+/-N%]
Bundle Size         [NkB]     [NkB]     [+/-N%]
─────────────────────────────────────────────────
Verdict: [Faster / Slower / No significant change]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## Quality Gates

- [ ] Metric type identified
- [ ] At least 3 measurements taken (for averages)
- [ ] Results saved to .claude/benchmarks/
- [ ] Comparison shown if before/after mode
- [ ] Verdict: faster, slower, or no change

---

## Edge Cases

**No meaningful diff:** If the change is less than 5%, call it "no significant change" — do not over-interpret noise.

**Lighthouse score needed:** Instruct the owner to run Lighthouse in Chrome DevTools (F12 → Lighthouse tab). Enter scores manually.
