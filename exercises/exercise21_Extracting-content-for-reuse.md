# Exercise 21: Extract scientific content from a publication for re-use

Goal: turn one publication into structured, **checkable** content you could re-use — in a review, a
grant background section, a methods comparison, or an interactive summary for your group meeting.

Grouping: alone, review in pairs
Time: 30 min (25 min work + 5 min plenary)

## Step 1: Choose your publication (2 min)

Use your own PDF if you brought one. Otherwise take one from the shared `inputs/` folder, e.g.`10.1111-tpj.14345.pdf` 

Record the DOI in your provenance log **before** you start. The DOI, not the filename, is the persistent identifier.

## Step 2: Structured extraction, with source locations (5 min)

Ask for a table, never prose. Prose cannot be checked; a table with locations can.

Use Sonnet 5.5 medium.

```
From the uploaded PDF in inputs only, extract:

| DOI | # | Claim | Evidence type (figure/table/text) | Location (page, figure or table number) | Quantitative value + unit | My confidence it is stated verbatim |

Rules:
- One row per distinct claim in the Results.
- If a value is derived rather than stated, mark it DERIVED and say from what.
- If you cannot locate something in the PDF, write NOT IN SOURCE. Do not infer.
```

Check the output, once you are happy with it. For the next step, change the model to 'Haiku 4.5'.

```
Write out this overview as a markdown file in the outputs folder. Start the file name with today's date in the format YYYYMMDD.
```

## Step 3: Extract the method parameters (5 min)

```
List every experimental or computational parameter needed to repeat the main
analysis: software and versions, parameter settings, thresholds, statistical
tests, normalisation, sample sizes, exclusion criteria, hardware if relevant.

Output two tables:
(a) STATED IN PAPER — with location,
(b) MISSING — what a reader would have to guess or request from the authors.
```

Table (b) is the real deliverable. It is the reproducibility audit of the paper you are about to build on.

## Step 4: Verify (4 min)

Open the PDF yourself. Pick **three rows at random** from Step 2 and check them against the paper.

Mark each: ✅ correct · ⚠️ right value, wrong location · ❌ not in the paper.

## Step 5: Make it re-usable (7 min)

Pick one and produce it, saving into `outputs/`. Try to do the poster as well in the time slot. If you are quick, do all three. 

Examples:

- **A re-usable svg graphics** — from a png to an editable svg, or from a figure to a new svg with the same data but a different style.
- **A poster** — ask for a poster based on the Center's template, showing the key claims and figures-as-described.
- **Illustration based on a simple data file** — create the table as a CSV, so it can be merged with extractions from other papers later.

Whatever you choose, require a footer containing: source DOI, model and version, extraction date, and the save prompts as notes.md.

Example prompts:

**svg graphics**
```
In outputs, create a svg file of the graphics in Figure 4 a. I would like to edit the file for a course presentation.
```

**Poster**

```
Using the poster template in the inputs folder (20250724 VIB-PSB-Scientific poster.svg), create a poster about this software application. Keep the poster visual and do not overload it with text. Next to the images from the publication, two more images are in the input folder.

Think about a narrative starting from a hook.
For a scientific poster, especially one based on research data, reduce both the presentation and visual design to 5 essentials:

One clear message
The viewer should understand the main takeaway within 5–10 seconds.
Put it prominently in the title or as a one-sentence conclusion.
A simple visual story
Use a clear flow: Question → Approach → Key results → Conclusion.
Avoid reproducing the structure of a scientific paper.
Strong figures, minimal text
Figures, diagrams, and images should carry the story.
Aim for roughly 50–70% visual content.
Each figure should communicate one main point.
Clear visual hierarchy
Title → section headings → figures → short explanatory text.
Use 2–3 font sizes, consistent colors, alignment, and enough white space.
The important content should be readable from approximately 1.5–2 m away.
Human explanation
The poster supports the presenter rather than replacing them.
Prepare a 30-second overview and a 2–3 minute explanation.
Include a QR code/contact link for people who want details afterwards.

The poster should attract from a distance, explain at arm's length, and provide details only when someone chooses to look closer.

Propose a draft poster layout and content, and ask for feedback before finalizing it in outputs/poster.
```

**illustration from a data file**
```
Based on the printed version Figure 5 b, create a Python script which would reproduce the illustration. Create an environment file (e.g. micromamba) with which the illustration could be reproduced. Create the associated input file(s) e.g. CSV file with the corresponding minimal headers. Write it in the figure scripts folder.
```

## Step 6: Log it

Append the row to `AI-provenance-log.md`, including your verification result from Step 4.

## Plenary debrief (5 min)

- Which part of the output would you be willing to put in a manuscript as-is? Which not?
- If the same prompt is run next month on an updated model, what in your output should stay identical, and what may legitimately change?
