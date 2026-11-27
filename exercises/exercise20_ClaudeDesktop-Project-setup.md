# Exercise 20: Set up a reproducible Project in Claude Desktop

Everything you do later today happens inside this Project. The point is not the tool tour — it is
that your context becomes **explicit and shareable** instead of living in a private chat.

Grouping: in pairs
Time: 15 min

## Step 1: Get the project template

Use the template in the course repository: `templates/claude-project-template/`.

- Copy the folder `templates/claude-project-template/` to `~/claude-workshop/`. Git is not required.
- Optional, if you use git: run `git init` in `~/claude-workshop/` and make any remote repository **private**.

Copy the PDFs from the shared folder (or your own publication) into `inputs/`. This folder is ignored
by git on purpose: paywalled PDFs and unpublished manuscripts must not end up in a repository. Record
each DOI in `sources.md` instead.

## Step 2: Open the provenance log

The template already contains `AI-provenance-log.md` with the header. Add your names and the date at the top.

Find the model and version you are actually running: Claude Desktop → Settings, and the model name
shown in the chat. Write it down. "Claude" is not a version.

## Step 3: Create a Project

In Claude Desktop, create a Project named `Workshop <your name>`. Add the folder `~/claude-workshop/` as the project folder.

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
