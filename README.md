# Claude Code skills and agents

132 skills and 10 agents for Claude Code, as plain Markdown files.

```bash
git clone https://github.com/zootric/claude-config-site.git
cd claude-config-site
./install.sh
```

Restart Claude Code, then type `/` to see them.

Browse first: https://claude-config-zootric.vercel.app

## Or set the whole thing up with one prompt

The files above are the skills. [SETUP-PROMPT.md](SETUP-PROMPT.md) is the system around them: paste it into a new Claude Code chat and it builds the configuration, which is the global rules that load in every session, the project structure every build starts from, two layers of memory, the hooks that make those automatic, and this library installed at the end.

It asks you seven questions first and writes your rules from your answers, so you get the shape of the system on your own stack and your own work, not a copy of somebody else's setup. Read it before you run it: it writes to `~/.claude`, and if you say yes to the git repository it pushes that folder to a remote you supply.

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
| `SETUP-PROMPT.md` | The prompt that sets up the whole configuration |
| `CREDITS.md` | Attribution for every third-party skill |
| `LICENSES/` | The full MIT and Apache-2.0 licence texts |
| `index.html` | The web page |

## Sanitised, not secret

These are real working files with the identity removed. Client names, project names, email addresses, personal handles, machine paths and the company's own name are rewritten before publishing.

Where a skill only assumed a vendor, the name is replaced with the role it played. It says "the payment provider" or "the database platform" instead, and tells the agent to work out what your project actually uses and apply the method to that. Where a skill is about a named tool, it still names it, because there the name is the method: a skill about animating React components cannot stop saying React and still mean anything.

Two skills were not fixable by swapping words, because their whole shape assumed one host: `deploy` and `production-readiness`. Both are rewritten here. `deploy` now starts by detecting what the project actually deploys to, keeps the universal rule that a green build does not mean the site serves, and carries the known silent failures of several hosts as a reference table instead of assuming one. `production-readiness` keeps all 111 concepts and the four-tier sorting, but the two tiers that depend on your platform are now a method for working them out rather than somebody else's answers. Each rewrite says so at the bottom.

Inside code the placeholder is `YOUR_PROVIDER`, in capitals on purpose. **Fill those in before you run anything.** A search or a check left unfilled will still run, find nothing, and look like a pass. That matters most in the security skills.

A file that could not be cleaned was left out. This library is smaller than the full system it comes from: 28 skills are held back, almost all of them about running a business rather than building software.

Companion documents that a skill depends on are included, 16 of them, and they went through the same checks.

Separately, 16 files point at a path under `~/.claude/` that is not shipped: a helper script, or a note holding one of the author's own working rules. Those pointers will not resolve on your machine. The skill reads and works without them, and nothing in it depends on what they held.

## Who wrote what

74 of the 132 skills are third-party work, redistributed under MIT or Apache-2.0. Each of those files keeps its `source:`, `license:` and `modified:` lines in its frontmatter, ends with a section naming its origin, and is listed in [CREDITS.md](CREDITS.md) with its author, upstream repository and licence. The licence texts are in [LICENSES/](LICENSES). The remaining 58 are house-authored.

Of those, 14 build on work by other people without redistributing it, and CREDITS.md has a second table naming what each one draws on. Some skill names and ideas also follow [garrytan/gstack](https://github.com/garrytan/gstack). A phrase-level comparison of all 31 same-named skills found no shared wording, so those are separate write-ups rather than copies, but the names came from there and it is worth your time.

Every third-party file has been modified, because the sanitising above applies to all of them equally. The canonical, unmodified version is always at the upstream repository.

If a third-party skill helps you, star or follow its upstream repository. That is also where to find the original.
