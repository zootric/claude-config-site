# Claude Code skills and agents

132 skills and 10 agents for Claude Code, as plain Markdown files.

```bash
git clone https://github.com/zootric/claude-config-site.git
cd claude-config-site
./install.sh
```

Restart Claude Code, then type `/` to see them.

Browse first: https://claude-config-zootric.vercel.app

**Before you install:** a skill with the same name as one of yours will overwrite it. If you have edited yours, take a copy first. The script also writes to `~/.claude/agents/`, so check that folder too.

## Take only what you want

Skills are independent of each other. Copy one folder from `skills/` into `~/.claude/skills/` and ignore the rest.

## What is in here

| Path | What it is |
|---|---|
| `skills/` | One folder per skill, each with a `SKILL.md` and any companion documents |
| `agents/` | One `.md` file per agent |
| `install.sh` | Copies skills to `~/.claude/skills/` and agents to `~/.claude/agents/` |
| `zootric-skills.zip` | Everything in one download |
| `skills.json`, `skills.csv` | The catalogue as data |
| `CREDITS.md` | Attribution for every third-party skill |
| `LICENSES/` | The full MIT and Apache-2.0 licence texts |
| `index.html` | The web page |

## Sanitised, not secret

These are real working files with the identity removed. Client names, project names, email addresses, personal handles, machine paths and the company's own name are rewritten before publishing.

Technology and platform names are replaced with the role they play. A skill says "the payment provider" instead of naming one, and tells the agent to detect what your project actually uses and work with that. So the skills are not tied to one company's stack.

Inside code the placeholder is `YOUR_PROVIDER`, in capitals on purpose. **Fill those in before you run anything.** A search or a check left unfilled will still run, find nothing, and look like a pass. That matters most in the security skills.

A file that could not be cleaned was left out. This library is smaller than the full system it comes from: 28 skills are held back, almost all of them about running a business rather than building software.

Companion documents that a skill depends on are included, 16 of them, and they went through the same checks. A few skills still mention a helper script that is not shipped; the skill reads and works without it.

## Who wrote what

74 of the 132 skills are third-party work, redistributed under MIT or Apache-2.0. Each of those files keeps its `source:`, `license:` and `modified:` lines in its frontmatter, ends with a section naming its origin, and is listed in [CREDITS.md](CREDITS.md) with its author, upstream repository and licence. The licence texts are in [LICENSES/](LICENSES). The remaining 58 are house-authored.

Of those, 14 build on work by other people without redistributing it, and CREDITS.md has a second table naming what each one draws on. Some skill names and ideas also follow [garrytan/gstack](https://github.com/garrytan/gstack). A phrase-level comparison of all 31 same-named skills found no shared wording, so those are separate write-ups rather than copies, but the names came from there and it is worth your time.

Every third-party file has been modified, because the sanitising above applies to all of them equally. The canonical, unmodified version is always at the upstream repository.

If a third-party skill helps you, star or follow its upstream repository. That is also where to find the original.
