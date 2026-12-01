# Exercise 25 (take-home): A scheduled, scope-stable PubMed alert with LLM triage

Goal: build a recurring literature alert where **retrieval is reproducible** and **triage is
explicitly not**. The payoff appears a week after the workshop, which is why this is homework.

Grouping: alone, or with the person who runs your group's journal club
Time: 30 min to build, 5 min per week to use

Prerequisite: Exercises 20–23. The governance answers you wrote in Exercise 23 apply here with more force, because this agent runs when you are not watching.

## The design in one line

PubMed decides *what* you see (deterministic, versioned, re-runnable by anyone).
The model decides *what to look at first* (non-deterministic, never the final word).

Keep that split and this is a defensible research tool. Blur it and you have an unauditable filter sitting between you and your literature.

## Step 1: Build and pin the query (10 min)

Write the query **in a file**, `alerts/query.txt`, not in the task prompt. It is a research material:
it gets versioned, reviewed and cited in your methods if the alert ever feeds a review.

```
("protein structure prediction"[tiab] OR "structure prediction"[tiab] OR alphafold[tiab]
 OR "Protein Conformation"[MeSH] OR "Models, Molecular"[MeSH])
AND (benchmark*[tiab] OR evaluation[tiab] OR accuracy[tiab])
NOT (preprint[pt])
```

Two things that will otherwise quietly break the alert:

- **Never rely on MeSH alone.** MeSH terms are added weeks to months after a record appears, so a pure `[MeSH]` query is close to blind to exactly the new papers an alert exists to catch. Always pair `[MeSH]` with `[tiab]` text words and synonyms.
- **Test the query in the PubMed web interface first** and record the hit count. If a seven-day
  window returns 300 papers, the scope is wrong — fix the query, not the triage prompt.

## Step 2: Check the date trap (5 min)

Use `datetype=edat` (Entrez date — when the record entered PubMed), **not** `pdat` (publication date).
Publication dates are revised retroactively when a paper moves from ahead-of-print to an issue, so a
`pdat` window both duplicates records you have seen and drops records you have not.

Then use a window **wider than your interval**: `reldate=10` on a weekly run. The overlap is
deliberate — it absorbs a missed run, a holiday, and the fact that the task only fires while the app is open. Duplicates are removed by PMID in Step 3; gaps cannot be recovered at all.

A single retrieval call:

```
https://eutils.ncbi.nlm.nih.gov/entrez/eutils/esearch.fcgi
  ?db=pubmed
  &term=<contents of alerts/query.txt, URL-encoded>
  &datetype=edat&reldate=10
  &retmax=200&retmode=json&sort=date
```

then `efetch.fcgi?db=pubmed&id=<comma-separated PMIDs>&rettype=abstract&retmode=xml`.

Register an NCBI API key (3 requests/s without, 10 with) and keep it in your environment — **not** in `query.txt`, and not in a file you push to a repository.

## Step 3: Give it a memory (5 min)

A scheduled run starts fresh with **no memory of previous runs**. Continuity has to live on disk:

```
alerts/
├── query.txt            # the pinned query — versioned
├── seen-pmids.txt       # append-only ledger, one PMID per line
└── runs/2026-W49.md     # one note per run, never overwritten
```

The ledger is what makes the overlapping window safe and what makes the alert auditable: it is the
record of exactly which papers were surfaced to you and when.

## Step 4: Create the scheduled task (5 min)

In Claude Desktop, create a weekly task. The prompt must be **fully self-contained** — it cannot see this conversation or any previous run:

```
Within the current project and its project folder (claude-project-workshop-demo, connected from the user's computer), carry out the following PubMed alert. Work in that folder; all paths below are relative to it. Nobody may be watching: do not ask questions, and send anything the user must read with SendUserMessage.

0. Use the PubMed connector first, then the built-in browser with the E-utilities URL, and otherwise write a failure note and stop. That stops a run from silently switching route.with the in-built browser.
PubMed connector: select:mcp__PubMed__search_articles,mcp__PubMed__get_article_metadata, 
Record the route in the run note. 
1. Read alerts/query.txt. Use it verbatim. Do not rewrite, expand or "improve" the query.
2. Call PubMed esearch with that term, datetype=edat, reldate=10, retmax=200.
3. Read alerts/seen-pmids.txt and drop every PMID already listed.
4. For the remaining PMIDs, efetch the abstracts.
5. Create an output csv file <ISO year-week-day>-overview.csv
   For each new paper, output one row:
   | PMID | Title | Journal | EDAT | Relevance 1-5 | One-line reason | Flag |
   - Judge relevance ONLY from title and abstract.
   - If the abstract does not state something, write NOT IN ABSTRACT. Never infer methods, sample sizes or results.
   - Flag = METHODS if it introduces a method we could adopt, COMPETITOR if it overlaps our current project, REVIEW, or NONE.
6. Create an artifact of this daily update with a traffic light system (5 color scale for relevance).  
7. Write the table to alerts/runs/<ISO year-week-day>.md, with a header recording: run date, the query file's contents, the model and version, the esearch URL used, total hits, and new-after-dedup count.
8. Append the new PMIDs to seen-pmids.txt.
9. Each note should state which access route was used and which tools were loaded. If the search returned zero results or the request failed, say so explicitly in the run note. Do not write an empty success. 

Additional rules: never invent PMIDs, titles, journals or dates; copy values exactly as returned. If PubMed cannot be reached from this environment, or a file is missing, write that in the run note (step 8), do not touch seen-pmids.txt, and report it with SendUserMessage. Finish with a short message: new-paper count, the run-note path, and "Not checked against the full text by me: <list>".
```

Suggested cron: `0 8 * * 1` (Mondays, 08:00 local). Recurring tasks are dispatched with a few minutes' deterministic delay, and a task due while the app is closed runs at next launch — which is precisely why Step 2 uses an overlapping window.

## Step 5: Verify the first two runs (5 min each)

Do not trust it until you have audited it twice.

- Re-run the same `esearch` URL yourself in a browser. Does the hit count match the run note?
- Pick three rows and check the relevance reason against the actual abstract.
- Confirm week 2 shows **no** PMIDs that appeared in week 1.
- Deliberately break it: rename `seen-pmids.txt` and confirm the run reports the problem instead of
  silently starting over.

Log all of this in `AI-provenance-log.md`.

## Where this stays honest

**Reproducible:** the PMID set. Anyone with `query.txt` and a date range gets your exact retrieval.
That is the part you can put in a methods section.

**Not reproducible:** the ranking, the one-line reasons, the flags. Re-run the same abstracts and you get different wording and some different scores.

So: this is a tool for **staying current**, and it is a prioritiser. It is **not** the
inclusion/exclusion step of a systematic review — PRISMA expects a documented, reproducible screening
protocol with human screeners. LLM triage can serve as a second screener or a pre-ranking, with human
adjudication, and it must be reported as having been used.

A paper you never see because the model scored it 2/5 is invisible to you. Read the full table
occasionally, not only the top rows — and keep the ledger, because it is the only evidence of what
was filtered out.

### Discuss at your next group meeting

- Who in the group would notice if this alert silently returned zero results for a month?
- Does the retrieval scope belong to you, or to the group? (A query file in the group repository beats five private alerts that nobody can compare.)
