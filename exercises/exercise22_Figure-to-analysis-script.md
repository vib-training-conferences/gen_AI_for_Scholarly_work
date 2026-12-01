# Exercise 22: From a published figure to a runnable analysis script

Goal: reconstruct a published graphic as a documented R or Python script — and, more importantly,
produce the list of everything the figure does **not** tell you.

Grouping: single person. **Role split: the person with less coding experience drives the conversation and interrogates the assumptions; the other reads the code critically.** Do not swap this around.

Time: 35 min (30 min work + 5 min debrief)

## Step 1: Pick one figure (3 min)

Take one panel — not a whole multi-panel figure — from the publication you used in Exercise 21.
A boxplot, volcano plot, heatmap, growth curve or bar chart with error bars works well.
Screenshot it or point Claude Desktop at the PDF page.

## Step 2: Make it describe before it codes (5 min)

```
Describe this figure panel as a specification, not as code:
- What is plotted on each axis, with units?
- What is the geometry (points, bars, boxes, lines) and what does each visual element represent?
- What does the error bar or shaded band represent — SD, SEM, CI? State NOT SPECIFIED if the caption does not say.
- What transformation or normalisation appears to have been applied?
- What is n, and per what?

For each item, say whether it is STATED in the paper (give the location) or INFERRED by you.
```

Read the INFERRED items. Those are the reproducibility gaps.

## Step 3: Generate synthetic data that matches the specification (5 min)

You almost certainly do not have the underlying data. That is a realistic situation.  

```
Create the synthetic data underpinning the graphs. Create the associated input file(s) e.g. CSV file with the corresponding minimal headers.  Add a comment block at the top stating clearly that this is SYNTHETIC data generated for a figure-reconstruction exercise and must never be presented as the published data. Write them in the figure scripts folder.
Write out the code for generating the synthetic data together with an environment file (e.g. micromamba) with which the graph could be reproduced. Write it in the figure scripts folder.
Indicate the random seed you used to generate the synthetic data. If you are using R, use set.seed(). If you are using Python, use numpy.random.seed() or random.seed().
```
Check the created environment file and the synthetic data file(s) into your session folder. The environment file is important for reproducibility, as it allows others to recreate the same software environment you used to generate the figure. The seed is non-negotiable. Without it, the script is not reproducible even on your own machine.

## Step 4: Reconstruct the plot (8 min)

```
Now write the plotting code (ggplot2 / matplotlib) that reproduces the panel from
that synthetic dataset. Requirements:
- the script runs top to bottom in a fresh session with no manual steps;
- every non-obvious choice carries a comment saying whether it came from the
  paper or from your inference;
- the script prints sessionInfo() (R) or the package versions (Python) at the end;
- list the package dependencies at the top.
```

or 

```
Based on the printed version Figure 5 a, left graphics, write R (or Python) code that generates a synthetic dataset consistent with the specification above: same variables, same units, same approximate ranges and group sizes. Set an explicit random seed if relevant. 

- the script runs top to bottom in a fresh session with no manual steps;
- every non-obvious choice carries a comment saying whether it came from the
  paper or from your inference;
- the script prints sessionInfo() (R) or the package versions (Python) at the end;
- list the package dependencies at the top.

Create an environment file (e.g. micromamba) with which the graph could be reproduced. Create the associated input file(s) e.g. CSV file with the corresponding minimal headers. Create the synthetic data underpinning the graphs. Add a comment block at the top stating clearly that this is SYNTHETIC data generated for a figure-reconstruction exercise and must never be presented as the published data. Write it in the figure scripts folder. 
Write out a markdown file with the description of how to reproduce this figure creation. What do I have to install stepwise to re-run your analysis?
```

Run it. It will probably fail the first time — that is normal. Paste the error back rather thandescribing it, and iterate.

## Step 5: The reviewer list (5 min)

```
Produce a list titled "What this figure does not tell me", covering everything a reader would need from the authors to redo this analysis with the real data:
statistical test and its assumptions, multiple-testing correction, exclusion
criteria, batch handling, software versions, and the raw data location.
```

Compare it with the "MISSING" table from Exercise 21. The overlap is your reproducibility verdict on this paper.

## Step 6: Save and log (4 min)

Save into `outputs/`: the script, the generated figure, and the "what this figure does not tell me" list as a markdown session file. Append the provenance row, including the exact model version and the random seed.

## Debrief (5 min)

- Which inferred assumption would most change the conclusion if it were wrong?
- The script reproduces *the appearance* of the figure, not the finding. Where is the line, and how would you explain it to a PhD student who is excited by this?
- What would you now require from your own group when they submit a figure?
