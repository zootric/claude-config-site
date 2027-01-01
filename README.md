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

### Download and install
46 skills and 10 agents ship as plain Markdown files you can use yourself.

    git clone https://github.com/zootric/claude-config-site.git
    cd claude-config-site
    ./install.sh

That copies `skills/` into `~/.claude/skills/` and `agents/` into `~/.claude/agents/`.
Restart Claude Code and type `/` to see them. A file you already have under the same
name is overwritten, so take a copy first if you have edited one.

Prefer not to run a script? Download [`zootric-skills.zip`](zootric-skills.zip), or
take any single file from the page. Each skill is one self-contained `SKILL.md` and
depends on nothing else here.

The full catalogue is also published as [`skills.json`](skills.json) and
[`skills.csv`](skills.csv): 328 rows covering every skill, agent and command.

### What is not here
Skills written by other people are credited and linked to their own repositories
rather than copied into this one, so their authors keep the traffic. The rest are
ours, with client names, internal tooling and operational detail removed. Where a
file could not be cleaned, it was left out instead of being patched through.

### What this is not
- No client names, client work, or private repositories.
- No internal operations, pricing, credentials, or infrastructure.

Static page: `index.html`, plus the files. Nothing to build.
