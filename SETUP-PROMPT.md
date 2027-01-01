# Set up my Claude Code system

Paste this into a new Claude Code chat. It builds the configuration, not the
project: global rules, two memory layers, hooks, the skill library and the
structure every new project starts from. Method published at
https://claude-config-zootric.vercel.app

---

You are setting up my global Claude Code configuration from scratch. Everything
below happens in `~/.claude`, not inside any project. Work through the steps in
order and show me what you changed at the end of each one.

Two rules that hold for the whole job:

- Never overwrite a file that already exists. Show me a diff and wait. If I
  approve it, merge rather than replace, and keep my lines.
- Never write a secret, an API key, a password, a client name or a price into
  any of these files. They are configuration, and configuration gets shared.

## Step 1. Ask me first, then stop

Ask me these seven questions in one message and wait for my answers. Do not
start writing files until I reply.

1. What do I do, and who do I do it for? One or two lines.
2. What do I build most often? Websites, apps, content, video, automations,
   data work, something else.
3. My default stack, if I have one: language, framework, hosting, database.
4. My brand: name, the colours, the fonts, and the tone I write in.
5. What is never allowed in my work? Words I ban, defaults I refuse, patterns
   I hate.
6. Do I want this configuration kept in a private git repository, so it follows
   me between machines? If yes, give me the address of an empty private
   repository, or tell me you want me to walk you through making one.
7. Where do my projects live on disk?

Use my answers everywhere below. Where I give you nothing to go on, write a
sensible default and mark that line `TODO` so I can find it later.

## Step 2. Build the folders

```
~/.claude/
  CLAUDE.md          the rules, loaded in every session
  settings.json      hooks; leave permissions I already have alone
  memory/
    MEMORY.md        the index, one line per fact
  skills/            global skills, one folder each
  agents/            specialist agents, one file each
  commands/          slash command shims
  scripts/           hook scripts
```

Create only what is missing.

## Step 3. Write `~/.claude/CLAUDE.md`

This file loads in every session on every project, so it holds the rules, never
the content of any one job. Write it in my words, from my answers, with these
sections.

**Operating rules.**

1. *Save globally.* Any skill or agent created in any session is saved to the
   global folder, so every future session has it. A skill goes in
   `~/.claude/skills/<name>/SKILL.md`, an agent in `~/.claude/agents/<name>.md`.
   Only something genuinely specific to one project is saved inside that
   project.
2. *Project structure is mandatory.* Every project has a `CLAUDE.md` at its
   root and a `.claude/` folder holding `brand.json`, with optional
   `skills/` and `agents/` for that project alone. Check this exists before any
   work starts, and create it if it does not. Name the folder my projects live
   in, from my answer to question 7.
3. *Session start protocol.* Read the global rules, then the project
   `CLAUDE.md`, then `.claude/brand.json`. Only then plan the work. Before any
   task that touches design, copy, interface or code, list which specialist
   agents it needs and what each one will produce, then either run them or show
   me the list and wait.
4. *Project independence.* Brand lives in the project's `brand.json` and is
   read fresh every time. Stack lives in the project's `CLAUDE.md`. One
   project's decisions never leak into another.
5. *Engineering discipline.* Process comes before implementation:
   brainstorm before planning, plan before code, a failing test before a fix,
   root cause before a patch, review before a merge. Never claim work is done,
   fixed or passing without running the check in that same turn and reading its
   output. Confidence is not evidence.
6. *What runs without being asked.* List here only what is genuinely automatic,
   so I never assume a behaviour that is not wired up: this rules file, the
   memory injection hook, and any sync hooks. Add a hook to this list only
   after Step 5 has proved it runs.
7. *Manual tasks footer.* End every reply that has work left for me with a
   numbered list of exactly what I have to do by hand: the command, the setting
   path, the URL. Renumber it each time, repeat it until the list is empty, and
   never park your own work there.

**Universal standards.** These apply to every project whatever the stack. Write
the sections that fit what I build, and leave out the ones that do not.

- *Mobile.* Set form inputs to 16px on small screens, or iOS zooms the page on
  focus. That rule needs `!important` to beat utility classes. Touch targets
  44px minimum. Respect the safe area on fixed bottom bars. Test at 375px
  before anything is delivered. Never disable pinch zoom.
- *Accessibility.* Semantic elements, not a page of generic containers. Text
  contrast 4.5:1, interface contrast 3:1. Visible focus rings, always. Real
  labels, not placeholder text. Keyboard paths through the main flows.
  Never carry meaning with colour alone.
- *Interface laws.* Work to the ones that change decisions: match the patterns
  people already know; cut and group choices; make the primary action big and
  close to the hand; answer every action inside 400ms, with progress if the
  work takes longer; one clear primary action per screen; show options rather
  than making people remember them; reveal complexity progressively; let the
  product carry the complexity rather than the user; accept messy input and
  clean it up; group with proximity and shared boundaries; make the one thing that
  matters look different; design the high point and the ending.
- *Visual defaults to refuse.* Name the look that says a machine built it and
  nobody looked: the default purple gradient, the default typeface, pill
  buttons everywhere, glow, frosted panels, floating shapes, gradient text,
  stock photography, the same section background all the way down, default
  framework palettes. One of these is allowed only as a deliberate choice, with
  the reason written down.
- *Performance.* Largest paint under 2.5s, layout shift under 0.1. Compress
  images and serve a modern format. Nothing render blocking in the critical
  path. Lazy load below the fold. Dynamic import anything heavy.
- *Security.* Secrets never go in code. Every project carries a
  `.env.example` with placeholders and no real values. Sensitive keys stay on
  the server. Validate input on both sides. If a secret is ever committed,
  rotate it, do not just delete the commit.
- *Errors and empty screens.* Nobody sees a blank screen or a raw error.
  Design every state a screen can be in: empty, loading, error, offline, slow,
  no results, no permission, session expired, field validation, success.
  Error text says what went wrong and how to fix it.
- *Data durability.* A backup nobody has restored is not a backup. Before
  launch, document the backup and actually test the restore. Rate limit public
  and auth endpoints. Verify webhook signatures and make handlers safe to run
  twice. Migrate destructively in stages: add, backfill, switch, drop later.
- *Quality gates before handoff.* Build clean, types clean, no console errors,
  no placeholder text, no hardcoded secrets, tested at 375px, focus rings and
  alt text present, every state handled, `.env.example` current.

## Step 4. Set up memory, in two layers

Keep them separate or facts end up where nobody will read them.

- **Global:** `~/.claude/memory/`, for facts that hold across every project:
  who I am, how I like to work, decisions I have already made. One fact per
  file, with a name, a one line description and a type. `MEMORY.md` is the
  index: one line per fact, loaded every session, never the content itself.
- **Project:** one memory folder per project, for facts about that project
  only. It is keyed to the folder path, so the same project on another machine
  is a different store. Never put a cross-project fact here, because no other
  project will see it.

Create the global folder only. The per-project store is made for each project
as it appears, so do not invent one now. Seed `MEMORY.md` with its format at
the top, and record the rule for choosing a layer in it.

## Step 5. Wire the hooks

Hooks are what make a behaviour automatic. Claude cannot remember to do
something at session start; the harness has to run it. In
`~/.claude/settings.json`:

- One `SessionStart` script that prints the contents of
  `~/.claude/memory/MEMORY.md` on standard output, which is what puts the index
  into context before my first question.
- If I said yes to the git repository, that same script pulls first and prints
  afterwards. Give the event one script, not two: hooks on the same event run
  at the same time, so a separate pull and a separate print will race and the
  index arrives one pull behind.

For the repository itself: `git init` in `~/.claude`, then write a `.gitignore`
that ignores everything and allows back only the configuration, which is
`CLAUDE.md`, `SETUP.md`, `settings.json`, `.gitignore`, `memory/`, `skills/`,
`agents/`, `commands/` and `scripts/`. Write it in that order, as an allow
list. That folder also holds my chat history and full session transcripts,
which contain anything I have ever pasted into a chat, so an ignore list
written the other way round sends all of it to the remote the first time
anything runs `git add -A`. Then:

- Add the address I gave you as `origin`, confirm with me that the repository
  is private and empty, and show me `git ls-files` before the first push, so I
  can see exactly what is about to leave this machine.
- Push with `git push -u origin HEAD`, or a later pull has no branch to track.
- Add a `Stop` hook that commits and pushes, and only when something actually
  changed. Put it on `Stop` rather than on file edits, because work done
  through the shell never fires an edit matcher, and guard it so two runs at
  once cannot collide on the git lock.

Write every hook as a small script in `~/.claude/scripts/`, make it executable,
and run it once by hand to prove it works. A hook that fails silently is worse
than no hook.

## Step 6. Make the skills reachable

Do this part after Step 7, because until then there is nothing installed to
check.

A skill fires on its own from the `description:` line in the frontmatter of its
own `SKILL.md`. That line is the entire trigger, so it has to say when the
skill should fire and with what words. Check every installed skill has one,
and do the same for any command file of mine in `~/.claude/commands/`. Do not
write a command file for a skill that is already reachable from its own
`SKILL.md`. Save these
files as plain UTF-8 with no byte order mark: a mark breaks the frontmatter
silently, and the skill then simply never appears.

## Step 7. Install the library

Clone into a temporary folder. Never clone into `~/.claude` itself, where it
becomes a repository inside a repository, and never into a project I am
working on. Read
`install.sh` before running it. It copies the published skills into
`~/.claude/skills/` and the agents into `~/.claude/agents/`, and it overwrites
anything with the same name without asking, so first list the names I already
have that it would replace and wait for my answer. Keep mine unless I say
otherwise.

```
git clone https://github.com/zootric/claude-config-site.git
cd claude-config-site
./install.sh
```

Read `CREDITS.md` in that folder: many of the skills were written by other
people and are shared here under their own licences.

A skill that is about a named technology names it, because the name is the
method. A skill that merely assumed a vendor says the role instead, for example
"the payment provider" or "the database platform", and means whichever one my
project already uses. Work that out from the dependency manifest and the
config, ask me when it is still unclear, and fill in any `YOUR_PROVIDER`
placeholder before running a command that contains one.

## Step 8. Prove it and report

Do not tell me this worked until you have checked it. Then show me, in one
short table:

- how many skills and agents are installed, and any name of mine you kept
- every hook, and whether it ran clean when you ran it by hand
- whether the git repository is clean and in sync, if I asked for one
- every line you marked `TODO` for me to fill in

Say plainly which of those you have only run by hand. A session start hook
cannot fire in the session that wrote it, so the honest report is "ran clean,
not yet confirmed live", never "working". Then tell me to restart Claude Code
and check in a new chat that the index really arrives.

Check the repository last, after every other file is written, or it reports
clean and then the installer leaves a hundred files uncommitted behind you.

Last, write me one file I can read later: `~/.claude/SETUP.md`, saying what is
now in place, what is automatic and what I still do by hand.
