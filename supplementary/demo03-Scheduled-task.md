# Demo sheet 3 — The agent that runs without you

**Slot:** 02:05–02:10 (5 minutes), as Step 5 of Exercise 23 · **Leads into:** the Ex 23 debrief
**Mode:** watch only. State that explicitly — they will want to build it, and there is no time.

> **This demo cannot be improvised on the day.** It only works if the task has been running for a
> fortnight. Build it when you commit to the session date, not the week before.

## Prepare TWO WEEKS before — non-negotiable

- [ ] Build the alert from `exercises/exercise25_Scheduled-literature-alert.md` on your own machine,
      on a topic **you** care about. A demo of someone else's literature reads as theatre.
- [ ] Let it run at least **two** weekly cycles, so `alerts/runs/` holds two dated notes.
- [ ] In week 2, confirm no PMID repeats from week 1. That is the proof the ledger works.
- [ ] **Break it deliberately once:** rename `seen-pmids.txt` before a run and keep the resulting run
      note. This is the most valuable artefact on the whole sheet.
- [ ] Screenshot everything into a fallback slide — this demo touches the network twice.

## Prepare 10 minutes before

- [ ] `alerts/query.txt` open in the editor.
- [ ] The task's prompt open in the scheduled-tasks pane.
- [ ] Two run notes and the broken-run note open in tabs, ready to switch.
- [ ] Decide now whether you will press **Run now** live. If your query returns 200 hits it will be
      slow and dull — then skip it and show the artefacts instead.

## Run it (5 min)

**0:00 — The reframe.** "Everything you just did, you watched. This one runs on Monday at eight,
whether or not I am awake."

**0:30 — The query file.** Show `query.txt`. "The retrieval is deterministic and citable. Anyone with
this file reproduces my exact PMID set. That half goes in a methods section."

**1:30 — The task prompt.** Point at it and say: *each run starts fresh, with no memory of the last
one.* Ask them: "so how does it know what it already showed me?" Wait for the answer — someone will
say a file. Then show the ledger.

**2:30 — Two run notes.** Open week 1 and week 2. Show that week 2 contains no repeats. "The window
overlaps by three days on purpose, and the ledger removes the duplicates. Gaps I could never recover;
duplicates I can."

**3:30 — The broken run.** Open the note from your sabotaged run. "I renamed the ledger. It told me.
If it had not told me, it would have re-sent me 200 papers I had already read — and I would have
assumed the field exploded."

**4:15 — The governance hook.** "Go back to the four control points you wrote ten minutes ago. Which
one would you tighten now that nobody is in the room when it runs?" Take **one** answer, no more.

## Do not show

Building the task live · the E-utilities URL syntax · API keys on screen, ever · MeSH versus tiab
(that is in the exercise). Resist all four.

## The two sentences that must land

> Retrieval is reproducible. Triage is not. Keep them apart and this is a research tool; blur them
> and it is an unauditable filter between you and your literature.

> It runs when nobody is watching — so a silent failure stays silent.

## Transition

"Exercise 25 is the take-home. Build it on your own topic, audit the first two runs, and I will ask
you about it in a month."
