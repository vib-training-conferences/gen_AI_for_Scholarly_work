# Exercise 21: Extract scientific content from a publication for re-use

Goal: turn one publication into structured, **checkable** content you could re-use — in a review, a
grant background section, a methods comparison, or an interactive summary for your group meeting.

Grouping: alone, review in pairs
Time: 30 min (25 min work + 5 min plenary)

## Step 1: Choose your publication (2 min)

Use your own PDF if you brought one. Otherwise take one from the shared `inputs/` folder, e.g.
`PIIS0092867412010069.pdf`, `msb.20156351.pdf` or `gkad1025.pdf`.

Record the DOI in your provenance log **before** you start. The DOI, not the filename, is the
identifier that survives.

## Step 2: Structured extraction, with source locations (8 min)

Ask for a table, never prose. Prose cannot be checked; a table with locations can.

```
From the attached PDF only, extract:

| DOI | # | Claim | Evidence type (figure/table/text) | Location (page, figure or table number) | Quantitative value + unit | My confidence it is stated verbatim |

Rules:
- One row per distinct claim in the Results.
- If a value is derived rather than stated, mark it DERIVED and say from what.
- If you cannot locate something in the PDF, write NOT IN SOURCE. Do not infer.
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

## Step 4: Verify (7 min) — this is the exercise

Open the PDF yourself. Pick **three rows at random** from Step 2 and check them against the paper.

Mark each: ✅ correct · ⚠️ right value, wrong location · ❌ not in the paper.

Then tell the group leader next to you your error count. Nobody gets zero every time, and that is the
finding, not a failure.

## Step 5: Make it re-usable (5 min)

Pick one and produce it, saving into `outputs/`:

- **A re-usable summary block** — 150 words plus the claim table, formatted to paste into a review draft.
- **An interactive one-pager** — ask for a single self-contained HTML file showing the key claims and
  figures-as-described, with the DOI and the extraction date in the footer.
- **A structured data file** — the claim table as CSV or YAML, so it can be merged with extractions
  from other papers later.

Whatever you choose, require a footer containing: source DOI, model and version, extraction date,
and "verified rows: X of Y".

## Step 6: Log it

Append the row to `AI-provenance-log.md`, including your verification result from Step 4.

## Plenary debrief (5 min)

- How many errors did your pair find, and what type were they?
- Which part of the output would you be willing to put in a manuscript as-is? Which not?
- If the same prompt is run next month on an updated model, what in your output should stay identical,
  and what may legitimately change?
