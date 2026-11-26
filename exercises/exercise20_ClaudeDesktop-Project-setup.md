# Exercise 20: Set up a reproducible Project in Claude Desktop

Everything you do later today happens inside this Project. The point is not the tool tour — it is
that your context becomes **explicit and shareable** instead of living in a private chat.

Grouping: in pairs
Time: 15 min

## Step 1: Create a session folder on your laptop

Create `~/claude-workshop/` with three subfolders:

```
claude-workshop/
├── inputs/      # PDFs, CSVs — never edited
├── outputs/     # tables, scripts, outlines produced today
└── AI-provenance-log.md
```

Copy the PDFs from the shared folder (or your own publication) into `inputs/`.

## Step 2: Create the provenance log

Create `AI-provenance-log.md` with this header and nothing else yet:

```markdown
# AI provenance log — <your names> — <date>

| Date | Model/version | Exercise | Input files | Prompt | Output artefact | Verified against source | Residual risk |
|---|---|---|---|---|---|---|---|
```

Find the model and version you are actually running: Claude Desktop → Settings, and the model name
shown in the chat. Write it down. "Claude" is not a version.

## Step 3: Create a Project

In Claude Desktop, create a Project named `Workshop <your name>`. Attach the PDFs from `inputs/`.

## Step 4: Write project instructions

Project instructions are the part a colleague can be handed. Write 5–10 lines covering:

- who you are and what field you work in (the model cannot guess your conventions);
- what you want it to do by default (e.g. "always answer with a table that cites the page or figure number");
- what it must **not** do (e.g. "never state a numeric value that is not in the attached sources", "never invent a citation", "say explicitly when something is not in the sources");
- the output language and style.

A starting point to adapt, not to copy:

```
I am a group leader in <field>. The attached PDFs are my sources.
Answer only from the attached sources. For every factual statement, give the
page, table or figure it came from. If something is not in the sources, write
"NOT IN SOURCES" instead of inferring it. Never produce a reference I did not
give you. Use British English and short sentences.
```

## Step 5: Test that the instructions bite

Ask something deliberately unanswerable from your sources, e.g.

```
What was the exact buffer pH used in the cell lysis step?
```

If the answer invents a plausible pH instead of saying it is not in the sources, your instructions are
too weak. Tighten them and test again.

## Step 6: Log it

Append your first row to `AI-provenance-log.md`: this exercise, the model version, your project
instructions file, and what you verified.

### Discuss in your pair (2 min)

If you left today and gave this Project to your postdoc, what exactly would they receive, and what
would still only exist in your head?
