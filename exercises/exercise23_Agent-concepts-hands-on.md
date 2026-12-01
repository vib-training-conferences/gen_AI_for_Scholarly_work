# Exercise 23: Agent concepts, hands-on

Goal: feel the difference between a chatbot and an agent, and identify the four control points you would have to set as a group leader before letting your team run agents on lab data.

Grouping: in pairs
Time: 15 min (after a 5-minute framing)

## The three levels (framing, read once)

| | Who plans | Who executes | Who decides it is finished |
|---|---|---|---|
| **Chat** | model drafts, you plan | you | you |
| **Tool use** | you plan | model calls one defined tool | you |
| **Agent** | model | model, in a loop | model, within limits you set |

The step that matters is the **loop**: the agent acts, reads its own result, and decides the next
step. That is what makes it useful and what makes it need governance.

## Step 1: Run the same task as chat (4 min)

Ask, without giving it file access:

```
I have a folder of publication PDFs. Build me a comparison table of the
statistical methods used in each one.
```

Note what you get: instructions for you to carry out. **You** are the executor. Count how many manual
steps it expects from you.

## Step 2: Run it as an agent (6 min)

Give Claude Desktop access to your `inputs/` folder (Settings → Connectors / Filesystem; your
instructor will show where). Then:

```
Read every PDF in ~/claude-workshop/inputs/ and build a comparison table of the
statistical methods used in each: test, correction for multiple testing, software
and version, sample size. Write the result to
~/claude-workshop/outputs/methods-comparison.md.
Tell me which papers you could not read and why. Do not guess any value.
```

Watch what it does, not just what it returns. Note:

- how many steps it took on its own;
- every point where it asked permission, and every point where it did not;
- whether it reported failures honestly or silently skipped files.

Open the output file and check two rows against the PDFs.

## Step 3: The four control points (5 min)

For your own research group, write one sentence per control point in `outputs/agent-governance.md`:

1. **Reach** — which folders, drives, databases and services may an agent touch? What is explicitly
   off-limits (patient data, unpublished collaborator data, grant drafts under embargo)?
2. **Permission** — what may it do without asking? Reading is not writing; writing is not deleting;
   nothing leaves the institute without a human.
3. **Context** — what does it see, and does any of that constitute a data transfer under your DMP or
   your institute's policy?
4. **Stop** — when is it finished, how long may it run, and who notices if it loops?

## Step 4: The reproducibility question

An agent's run is a **trajectory**, not a single prompt. Re-running it will not reproduce the same sequence of steps.

In your pair, answer in two sentences each, in the provenance log:

- What would you have to record to make an agent run auditable after the fact?
- Which of today's outputs would you accept from an agent without reading the intermediate steps?

## Step 5: Instructor demo — the agent that runs without you (5 min)

Watch, do not type. The instructor shows a **scheduled task**: the same kind of agent, but with a
cron trigger and no human present at run time.

Two properties change everything about the governance answers you just wrote:

- each run starts **fresh**, with no memory of previous runs — continuity must live in a file;
- it runs when **nobody is watching**, so a silent failure stays silent.

Re-read your four control points with that in mind. Which of them would you tighten?

Build it yourself at home: `exercise25_Scheduled-literature-alert.md`.

## Debrief prompts for the plenary

- Who had an agent do something they did not expect? What was it?
- Did anyone's agent claim success on a file it had not actually read?
