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

## Step 2: Check the body of the `ea-intro-planner` skill (2 min)

Make yourself familiar with the body of the Skill. Open `skills/ea-intro-planner/SKILL.md` and read the instructions in the body. 

Note that the body is **not** read until the description has matched the task.
The body contains the phases of the Skill, and instructions for what to write in the temporary file and in the blueprint folder.

This is still a quite simple Skill, but it already shows the power of Skills: the agent can ask questions, write files, and produce a structured output that is not prose.

## Step 4: Check out the creator skill Anthropic provides to create advanced Skills of your choice

1. In the menu on the left for Claude Desktop, go to Customize
2. Click on the Skills tab 
3. Search for `skill-creator`
4. Open the Skill `skill-creator` and click on the contents tab.
5. Skim through the quite elaborate instructions of Skill creation. You will not be able to follow them in the time available, but you will see how much more you can do with a Skill than with a prompt.

## Step 5: Save and log

Save the file as `SKILL.md` inside a folder whose name is **identical** to the `name:` in your frontmatter.
Check the length of your description (a character counter, or ask Claude); it must stay under 1024 characters.

Append a row to `AI-provenance-log.md`: the Skill name, the version, and the trigger test result
(for example "4 of 5 should-trigger messages matched").

Next: Exercise 24 installs the `ea-intro-planner` skill in Claude Desktop and tests whether it really triggers.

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
