# Exercise 17A: Name and describe a Skill so that it triggers

Goal: understand that the `name` and the `description` of a Skill are what decide whether it is ever used,
by taking a working Skill (`ea-intro-planner`) apart and then writing your own with the `skill-starter` template.

Grouping: in pairs
Time: 10 min

Why this matters: an agent keeps only the `name` and `description` of every installed Skill in view (about 100 tokens each).
The body of `SKILL.md` is read only **after** the description has matched the task. A weak description means a Skill
that is never opened, however good its body is.

Files used:

- `.claude/skills/ea-intro-planner/SKILL.md` — the example to dissect
- `.claude/skills/skill-starter/SKILL.md` — the empty template you fill in

## Step 1: Take the example apart (3 min)

Open `skills/ea-intro-planner/SKILL.md` and read **only the frontmatter** (the block between the two `---` lines).
Do not read the body yet.

Highlight the four parts of the `description` in four colours, or copy them into the table:

| Element | Question it answers | Where in `ea-intro-planner` |
|---|---|---|
| What it does | What is the output? | |
| When to use it | In which situation should the agent pick it up? | |
| Trigger keywords | Which words would a real user type? | |
| What NOT to use it for | Where should the agent look elsewhere? | |

Then answer, in one sentence each:

- The `name` is `ea-intro-planner`. Which rules does it follow, and what must it match on disk?
- The description contains phrases a user would never say about "introductions", yet the Skill is meant to trigger on them. Which ones, and why?
- Which sentence prevents the agent from writing prose with this Skill? Where does it send the user instead?
- Something in the description is specific to one person rather than to the task. What would you change before sharing it with your group?

## Step 2: Predict the trigger (2 min)

Before testing anything, decide for each message whether `ea-intro-planner` should activate. Write **yes / no / unsure** and a reason.

| # | What a user types | Should it trigger? | Why |
|---|---|---|---|
| 1 | "Help me plan my introduction from these five papers." | | |
| 2 | "I have a stack of papers on my desk. What should my background section cover?" | | |
| 3 | "Write the first paragraph of my introduction about off-target effects." | | |
| 4 | "Make this paragraph sound more academic." | | |
| 5 | "Summarise this paper in five bullet points." | | |
| 6 | "Turn these abstracts into an outline of paragraphs." | | |

Compare with the other pair. Every disagreement points at a word that is missing from, or too broad in, the description.

## Step 3: Write your own name and description (4 min)

Pick **one recurring task from your own group** that is currently a prompt someone keeps in a text file
(for example: checking a methods section against a reporting checklist, drafting a response to reviewers,
turning a protocol into a table of reagents).

1. Open the `skill-starter` template in a text editor:
   <https://raw.githubusercontent.com/vib-training-conferences/gen_AI_for_Scholarly_work/refs/heads/main/.claude/skills/skill-starter/SKILL.md>
   (click **Raw**, then copy; or download the file).
2. Replace `name:` with a short, lowercase, hyphenated name for your task.
3. Replace the `TODO` in `description:` using this formula, in the **third person**, under 1024 characters:

   ```
   [What it does] + [When to use it] + [Trigger keywords a real user types]
   + [What NOT to use it for, and where to go instead]
   ```

4. Fill in `metadata:` (`author`, `version`). Leave the body of the file as it is: you write it in Exercise 17B.

A vague description and a usable one:

```
# ❌ Vague — will not trigger reliably
description: Helps with reviewer comments.

# ✅ What + when + trigger keywords + what NOT
description: Draft a point-by-point response to peer-review comments. Use when the
  user pastes reviewer comments, mentions "rebuttal", "response to reviewers" or
  "revision letter", or uploads a decision letter. Does not rewrite the manuscript
  itself; for that, use the academic-writer skill.
```

Rules for the `name` (the folder must have exactly this name):

```
name: pdf-processing       # ✅ valid
name: PDF-Processing       # ❌ uppercase not allowed
name: -pdf                 # ❌ cannot start with a hyphen
name: pdf--processing      # ❌ consecutive hyphens not allowed
```

## Step 4: Let your neighbours break it (1 min + take-home check)

Swap descriptions with another pair. **Without looking at the body**, they write:

- three messages that **should** trigger your Skill, phrased the way a colleague would actually type them;
- two near-misses that **should not**.

Then read them against your description. A message that should trigger but would not tells you which keyword to add.
A near-miss that would trigger tells you what to add to *What NOT to use it for*.

Optional, if you finish early: paste your description into a chat and ask

```
Here is the description of an agent Skill. Write five realistic messages that
should trigger it and five near-misses that should not. Then name the single
phrase in the description that is most likely to cause a false trigger.
```

## Step 5: Save and log

Save the file as `SKILL.md` inside a folder whose name is **identical** to the `name:` in your frontmatter.
Check the length of your description (a character counter, or ask Claude); it must stay under 1024 characters.

Append a row to `AI-provenance-log.md`: the Skill name, the version, and the trigger test result
(for example "4 of 5 should-trigger messages matched").

Next: Exercise 24 installs this Skill in Claude Desktop and tests whether it really triggers.

## Reference

| Field | Required | Constraints |
|---|---|---|
| `name` | **Yes** | Max **64 chars**. Lowercase letters, numbers, hyphens only. No leading, trailing or consecutive hyphens. **Must match the parent directory name.** |
| `description` | **Yes** | Max **1024 chars**. Non-empty. Says *what the skill does* and *when to use it*. |
| `license` | No | License name or a reference to a bundled license file. |
| `compatibility` | No | Max **500 chars**. Environment requirements. |
| `metadata` | No | Arbitrary string-to-string map. Common keys: `author`, `version`. |

## Discuss (2 min, plenary)

- Which sentence in your description would you remove if the Skill triggered too often? Which would you add if it never triggered?
- Why is "what NOT to use it for" as important as the trigger keywords when a group shares ten Skills?
- Who in your group should own the description of a shared Skill, and where does the authoritative copy live?
