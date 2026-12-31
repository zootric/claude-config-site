# The Zootric System

A public, sanitized snapshot of the agent library behind [Zootric](https://zootric.com),
the place where businesses get things done. You say what you need, people manage it,
AI runs the operations behind it, and real people do the work.

It shows the **skills, specialist agents and commands** that work runs on, on top of
[Claude Code](https://claude.com/claude-code). Every build follows the same order:
brainstorm, plan, test, verify.

**Live:** https://claude-config-zootric.vercel.app

### What this is
- A searchable showcase of our workflow and tooling.
- Generated directly from the system itself, so it stays honest.
- Skills tagged `ext` are third-party and open source. Each one names its upstream
  project and licence on the page.

### Download
The whole library is downloadable as [`skills.json`](skills.json) and
[`skills.csv`](skills.csv): 328 rows covering every skill, agent and command, with
category, description and third-party credits.

The skill files themselves are not published. They are written for our own machines and
carry client names, internal tooling and operational detail, so only the library and what
each entry does is public. For the third-party ones, the upstream repository linked on the
page has the original files.

### What this is not
- No client names, client work, or private repositories.
- No internal operations, pricing, credentials, or infrastructure.

Static page: `index.html`, plus the two data files. Nothing to build.
