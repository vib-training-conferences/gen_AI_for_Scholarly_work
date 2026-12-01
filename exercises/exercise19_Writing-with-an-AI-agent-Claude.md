# Exercise 19: Apply a Skill — an introduction outline from a completed literature search

Goal: drive the `ea-intro-planner` Skill end-to-end on a finished literature search, and then
critique its blueprint against your own sources. The Skill produces a **paragraph-by-paragraph
blueprint, not prose** — judging it is your job.

Grouping: in pairs
Time: 15 min

Prerequisite: Exercise 24 — the skill is installed and triggers.

## Step 1: Assemble the literature set (3 min)

Use your own completed search if you have one. Otherwise use the PDFs in `~/claude-workshop/inputs/`
plus the prepared source files in `exercises/data/0*_ea_intro_planner_*.txt`.

Write down, before you start, the one-sentence claim your introduction has to arrive at. If you cannot write it, the Skill cannot either.

## Step 2: Start the Skill (2 min)

In a new chat in your Project:

```
I have finished a literature search on <topic>. Help me plan the introduction for a paper arguing <your one-sentence claim>.
Follow the phases of the skill and write out the requested temporary file in output and the blueprint in the blueprint folder. 
```

Example:
```
<topic> complexes and proteomics data
<claim> The complexome contextualizes proteomics data to fingerprint biological states and highlight perturbed functional modules in disease
```

If the Skill does not pick up, name it explicitly:

```
Start the Intro planner skill (ea-intro-planner)
```

Note: This instruction could be added to the general project instructions, too.

"Follow the phases of the skill and write out the requested temporary file in output and the blueprint in the blueprint folder." 

## Step 3: Control the flow (8 min)

The Skill will interview you. **Answer concretely** — vague answers produce a generic outline.
Expect it to ask about your field, target journal, audience, the gap, and the role of each source.

Two things to insist on as it works:

- every paragraph in the blueprint names **which of your sources** support it;
- the research gap is stated as something the sources *fail to do*, not as a platitude.

If it drifts into writing prose, stop it: the deliverable is a blueprint.

## Step 4: Critique it against your sources (5 min)

This is the part that cannot be delegated. Go through the blueprint and mark:

- **Paragraphs supported by sources you actually have** — fine.
- **Paragraphs implying literature you did not search** — these are gaps in your search, and this is
  the most useful output of the whole exercise.
- **Any citation or claim attributed to a paper you do not recognise** — check it. If it does not
  exist, say so in the plenary.
- **The gap statement** — would a reviewer in your field accept it?

## Step 5: Save and log (2 min)

Save the blueprint to `outputs/intro-blueprint.md`. Append the provenance row: skill name and version,
model version, the source list, your one-sentence claim, and which paragraphs you accepted.

A blueprint is reproducible in structure but not in wording. Record the **source list and the claim** —
those are what let a colleague regenerate an equivalent plan.

### Reference

The Skill set used here: https://github.com/lnilya/effortless-academic-skills
Related skills in this repository: `ea-atomic-sentences`, `ea-results-analyser`, `ea-academic-writer`
(hand the blueprint to `ea-academic-writer` when you want prose).
