# Exercise 24: Add a Skill to Claude Desktop

A Skill turns "Alex has a clever prompt" into "the group has a documented, versioned procedure".
This exercise installs one and checks that it triggers.

Grouping: in pairs
Time: 10 min

Prerequisite: Exercise 17A (frontmatter) — you should understand what `name` and `description` do.

## Step 1: Get the skill folder

Either use the SKILL.md you drafted in Exercise 17A/17B, or take a ready one from the workshop
repository: `.claude/skills/ea-intro-planner/`.

The folder structure is fixed:

```
ea-intro-planner/
└── SKILL.md         # folder name MUST equal the `name:` in the frontmatter
```

Supporting files (scripts, reference documents, templates) live alongside `SKILL.md` in the same
folder and are referenced from the body.

## Step 2: Zip the folder

Zip the **folder**, not its contents. The template includes a script that does this and refuses to build a broken zip:

```bash
scripts/zip-skill.sh my-skill-name
```

It checks that the folder name equals `name:` in the frontmatter and that the first zip entry is the folder. The result is in `dist/` (ignored by git; the folder under `skills/` is the source).

To install a skill from the course repository instead, copy its folder into `skills/` first, e.g. `.claude/skills/ea-intro-planner/`.

Open the zip and confirm the first entry is the folder, not `SKILL.md`. This is the single most
common installation failure.

## Step 3: Install it in Claude Desktop

Settings → Capabilities → Skills → upload the zip. Confirm it appears in the list and is enabled.

## Step 4: Check that it triggers

Start a **new** chat and type something a colleague would plausibly type — not the skill's name:

```
I have a stack of papers on my desk and I need to work out what my introduction
section should cover. Where do I start?
```

Did the skill activate? If not, the `description` is the problem, not the body. Go back to
Exercise 17A, rewrite the description with the trigger words a real user would type, re-zip,
re-upload, and test again.

## Step 5: Version it like code

In your provenance log, record: skill name, version (add `metadata: version:` to the frontmatter if
it is yours), date installed, and where the authoritative copy lives.

A Skill that only exists in one person's Claude Desktop is not a group procedure. The authoritative
copy belongs in a git repository; the zip is a build artefact.

### Discuss (2 min)

Which recurring task in your group is currently a prompt that one person keeps in a text file?
That is your first Skill.
