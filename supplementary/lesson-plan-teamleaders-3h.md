# Lesson plan — Claude Desktop for scholarly work (3 h, team & group leaders)

**Target audience:** team leaders and group leaders (PI level), mixed computational literacy.
**Group size:** 8–20, working in pairs.
**Format:** hands-on workshop. Demos are capped at 5 minutes per block; the rest is participants typing.
**Prerequisites:** Claude Desktop installed and signed in, a local folder for the session, one publication of their own choice as PDF (plus fallback PDFs from `supplementary/`).

## Session goal

By the end of the session participants can use Claude Desktop to extract re-usable scientific
content from a publication, delegate a multi-step task to an agent, add a Skill to their Desktop,
and run that Skill on their own literature — and they can hand every one of these outputs to a
colleague who can reproduce it.

## The reproducibility thread

Reproducibility is not a separate block; it is the exit condition of every exercise. Each pair keeps
one file, `AI-provenance-log.md`, in their session folder. After every exercise they append a row:

| Date | Model / version | Exercise | Input files (name + hash or DOI) | Prompt (verbatim or file) | Output artefact | What I verified against the source | Residual risk |

Three rules are stated at the start and repeated at every debrief:

1. **A result you cannot regenerate is a result you cannot publish.** Prompts and inputs are
   research materials — they belong next to the data, under version control.
2. **The model is a drafting instrument, not a source.** Every number, claim and citation is checked
   against the original before it leaves the room.
3. **Non-determinism is real.** The same prompt will not give the same text twice. Pin down what must
   be stable (the script, the extracted table, the outline structure) and treat the prose as variable.

## Timing table

| Time | Teaching objective | Learning outcome | Learning experience | Material |
|---|---|---|---|---|
| 00:00–00:10 | Frame the session and the reproducibility thread | Participants can state why prompts and inputs are research materials | Short lecture + show the provenance log template | Slides, `AI-provenance-log.md` template |
| 00:10–00:15 | Orientation: Claude Desktop interface | Participants can locate Projects, file upload, connectors, Skills | Live demo (5 min, no slides) | `supplementary/demo01-ClaudeDesktop-orientation.md` |
| 00:15–00:30 | Exercise 20 — set up a reproducible Project | Participants have a Project with project instructions, a session folder and a provenance log | Hands-on, pairs | `exercises/exercise20_ClaudeDesktop-Project-setup.md` |
| 00:30–00:35 | Debrief block 1 | Participants compare project instructions | Plenary, 3 pairs read theirs aloud | Flipchart / HackMD |
| 00:35–01:05 | Exercise 21 — extract re-usable content from a publication | Participants can produce a structured, verifiable extraction (claims, methods, parameters, data availability) from a PDF | Hands-on, pairs; 5 min plenary debrief at the end | `exercises/exercise21_Extracting-content-for-reuse.md`, PDFs in `supplementary/` |
| 01:05–01:40 | Exercise 22 — from a figure to a runnable script | Participants can turn a published graphic into a documented R or Python script and judge where it is under-determined | Hands-on, pairs; 5 min debrief | `exercises/exercise22_Figure-to-analysis-script.md` |
| 01:40–01:50 | Break | | | |
| 01:50–02:10 | Agent concepts, hands-on | Participants can distinguish chat / tool use / agent, and can name the control points (tools, permissions, context, stop conditions) | 5 min lecture + 10 min exercise + 5 min scheduled-task demo | `exercises/exercise23_Agent-concepts-hands-on.md`, `supplementary/demo03-Scheduled-task.md`, `exercises/exercise25_...md` (take-home) |
| 02:10–02:35 | Skills: anatomy and installation | Participants can read a SKILL.md, write a triggering description, and add a Skill to Claude Desktop | 5 min demo + Exercise 17A (frontmatter) + Exercise 24 (install) | `supplementary/demo02-Skills-anatomy-and-install.md`, `exercises/exercise17A_Skill-frontmatter.md`, `exercises/exercise24_Add-a-skill-to-Claude-Desktop.md` |
| 02:35–02:55 | Exercise 19 — apply `ea-intro-planner` to a completed literature search | Participants can drive a Skill end-to-end and critique its outline against their own sources | Hands-on, pairs | `exercises/exercise19_Writing-with-an-AI-agent-Claude.md` |
| 02:55–03:00 | Wrap-up and team-leader transfer | Participants leave with one concrete rule to introduce in their own group | Round-robin, one sentence each | Slide with the three rules |

## Instructor notes

### Demo sheets — print these

There are exactly three demos, each capped at 5 minutes, each with its own run sheet:

| Slot | Demo | Sheet |
|---|---|---|
| 00:10 | Claude Desktop orientation | `supplementary/demo01-ClaudeDesktop-orientation.md` |
| 02:05 | The agent that runs without you (Ex 23, Step 5) | `supplementary/demo03-Scheduled-task.md` |
| 02:10 | Skills: anatomy and installation | `supplementary/demo02-Skills-anatomy-and-install.md` |

**Demo 3 must be built two weeks ahead** — it shows a scheduled task that has already run twice, and
cannot be faked on the day. Every sheet carries a screenshot-fallback step; do not skip it.

### Before the session

- Pre-install check the day before: Claude Desktop running, signed in, Filesystem/Developer settings
  reachable, and the ability to add a Skill (Settings → Capabilities → Skills). On managed VIB laptops
  this may need IT; do not discover it at 00:10.
- Prepare a USB stick / shared folder with: 3–4 open-access PDFs from `supplementary/`, one CSV
  (`exercises/data/excel_test.csv`), the `.claude/skills/` folder zipped per skill, and the
  provenance log template.
- Have a printed fallback: if the network or the service is down, Exercises 21 and 22 can be run as a
  paper exercise ("what would you need to specify for this to be reproducible?") — this is also the
  honest answer to the dependency question, so do not hide it.

### Block 1 (00:10–00:30) — orientation and Project setup

Demo only these four things, nothing more: Projects, adding files to a Project, project instructions,
and where Skills and connectors live. Resist showing features; they will find them.

The pedagogical point of the Project is that **the context is explicit and shareable**. A chat is
private and ephemeral; a Project with written instructions and attached files is something a
colleague can be given.

### Block 2 (00:35–01:05) — extraction

Expect a split: some pairs get a clean extraction, some get confident fabrication of a parameter that
is not in the paper. **Plant this.** Ask every pair during the debrief: "which line of your
extraction did you check against the PDF, and which did you not?" The pair that found a hallucinated
value is the most valuable contribution of the block — thank them publicly.

Push on structured output: ask for a Markdown table or a JSON/YAML block with a field for the page or
figure each item came from. Free prose cannot be checked; a table with source locations can.

### Block 3 (01:05–01:40) — figure to script

The deliverable is not a pretty plot. It is a script plus an explicit list of what the figure does
*not* tell you: sample sizes, normalisation, error bar definition, exclusion criteria, software
versions. Group leaders recognise this list instantly — it is the reviewer checklist.

Pairs with no coding background should still run this: they drive, the model writes, and their job is
to interrogate the assumptions. Make that the stated role split, so nobody sits out.

End with `sessionInfo()` / `pip freeze` and the script committed to the session folder. A script
without its environment is not reproducible, and that point lands best when they have just produced one.

### Block 4 (01:50–02:10) — agents

Five minutes of lecture, maximum. The only distinctions worth naming:

- **Chat** — the model writes text; the human executes everything.
- **Tool use** — the model calls a defined tool and reads the result.
- **Agent** — the model plans a multi-step task, chooses tools, loops, and decides when it is done.

Then the four control points, which is what leaders actually need: **what tools it can reach**,
**what it may do without asking**, **what it can see (context)**, and **when it stops**. Tie each one
to a lab-governance question: data leaving the institute, writes to shared drives, cost, and audit.

### Block 5 (02:10–02:35) — skills

Exercise 17A already covers the frontmatter and is well-tested; run it as written. Add Exercise 24 for
the installation into Claude Desktop, which is the new part. If a pair finishes early, send them to
`exercises/exercise17B_Skill-zipped.md` to draft the body.

The reproducibility framing of a Skill: a Skill is a **versioned, shareable prompt** — the thing that
turns "Alex has a clever prompt" into "the group has a documented procedure". That one sentence is
the point of the block.

### Block 6 (02:35–02:55) — applying the skill

Use `ea-intro-planner` on the participants' own literature where possible; the pre-prepared source
files in `exercises/data/0*_ea_intro_planner_*.txt` are the fallback. Insist on the final critique
step — the outline is judged against their sources, not admired.

### Wrap-up (02:55–03:00)

Round-robin, one sentence: "one rule I will introduce in my group on Monday." Write them on the
flipchart and send the photo afterwards. Common and good answers: prompts in the repo; a provenance
row per AI-assisted figure; no AI-generated citation enters a manuscript unverified; one shared Skill
instead of five private prompts.

### Take-home

`exercises/exercise25_Scheduled-literature-alert.md` — a weekly PubMed alert with LLM triage. It is
homework rather than a block because the payoff only appears a week later. It is also the cleanest
statement of the session's thesis: the retrieval is reproducible and citable, the triage is not, and
the design keeps those two apart. Send a reminder about it a week after the session.

## Assessment (formative, no grading)

- Each pair's `AI-provenance-log.md` has at least four rows at the end of the session.
- Each pair can show one artefact (table, script, outline) plus the input and prompt that produced it.
- Each participant names one control point they would set for agents in their own group.
