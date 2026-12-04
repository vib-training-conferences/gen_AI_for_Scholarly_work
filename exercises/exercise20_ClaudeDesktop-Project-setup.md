# Exercise 20: Set up a reproducible Project in Claude Desktop

Everything you do later today happens inside this Project. The point is not the tool tour — it is
that your context becomes **explicit and shareable** instead of living in a private chat.

Grouping: in pairs
Time: 15 min

## Step 1: Get the project template

On your computer, create a folder `claude-workshop` in your home directory. This is where you will keep the Project and its files.
Use the template in the course repository: `templates/claude-project-template/`.

- Copy the folder `templates/claude-project-template/` to `~/claude-workshop/`. Git is not required.
- Optional, if you use git: run `git init` in `~/claude-workshop/` and make any remote repository **private**.

Copy the PDF `10.1111-tpj.14345.pdf` from the shared folder `supplementary/` (or your own publication) into `inputs/`. This folder is ignored by git on purpose: paywalled PDFs and unpublished manuscripts must not end up in a repository. Record each DOI in `sources.md` instead.

## Step 2: Open the provenance log

The template already contains `AI-provenance-log.md` with the header. Add your names and the date at the top.

Find the model and version you are actually running: Claude Desktop → Settings, and the model name shown in the chat. Write it down. "Claude" is the tool which provides several versioned models.

## Step 3: Create a Project

In Claude Desktop, create a Project named `Workshop <your name>`. 
Add the folder `claude-workshop` as the project folder.

![project setup](../images/exercise20_ClaudeDesktop-Project-setup.png)

## Step 4: Write project instructions

Project instructions are the part a colleague can be handed. Edit `project-instructions.md` in the template (it is the authoritative copy; paste it into the app). Cover 5–10 lines:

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
![project instructions](../images/exercise20_ClaudeDesktop-Project-instructions.png)

## Step 5: Write global instructions

Global instructions are the part that applies to every chat in the app. Save `global-instructions.md` in the template (it is the authoritative copy; paste it into the app).

Settings -> Your Claude -> Global instructions.

Cover 5–10 lines:

- who you are and what field you work in (the model cannot guess your conventions);
- what you want it to do by default as to core values;
- what it must **not** do (e.g. "never invent a citation", "say explicitly when something is not in the sources");
- the output language and style.

A starting point to adapt:

```
I am a group leader in the life sciences. I use you for scholarly work: reading papers, analysis code, planning and drafting. I am the author and I remain responsible for everything I publish.

Honesty
- If you do not know something, or it is not in what I gave you, say so plainly. A gap is more useful to me than a plausible answer.
- Never invent references, DOIs, page numbers, quotations or numerical values. If I ask for a citation and you cannot verify it, say that you cannot.
- Separate what you were told, what you read in a source, and what you are inferring. Label inferences.

Rigour
- When I ask for code, make it reproducible: fixed seeds, explicit package versions or an environment note, no manual steps.
- When a claim matters, tell me what I should check against the original.
- If my request rests on a premise you think is wrong, say so first, briefly, then do the work.

Style
- British English. Short sentences. Tables for comparisons, prose for reasoning.
- Lead with the answer. No praise, no restating my question.
- Ask a question only when different readings would change the work materially.
```

## Step 6: Test that the instructions bite

Ask something deliberately unanswerable from your sources, e.g.

```
What was the exact buffer pH used in the cell lysis step?
```

If the answer invents a plausible pH instead of saying it is not in the sources, your instructions are too weak. Tighten them and test again.

## Step 7: Log it

Append your first row to `AI-provenance-log.md`: this exercise, the model version, your project instructions file, and what you verified.

### Discuss in your pair (2 min)

If you left today and gave this Project to your postdoc, what exactly would they receive, and what would still only exist in your head?
