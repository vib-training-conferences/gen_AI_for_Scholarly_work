# Claude project template

A small, readable starting point for scholarly work with Claude Desktop. Everything in Claude Desktop
(Project instructions, attached files, installed Skills) lives in the app, not in git. **This repo is
the authoritative copy** you paste and upload from, so a colleague can reproduce your setup.

## Use it

- **Copy the folder** to where you will work, e.g. `~/claude-workshop/`. Git is not required.
- **With git:** run `git init` in the copy. Any remote repository should be **private**.
- **As a GitHub template:** GitHub's *Use this template* works on a whole repository, so push this
  folder's contents to a repository of its own first and mark it as a template in its settings.

## What goes where

| Path | Purpose | Exercise |
|---|---|---|
| `project-instructions.md` | text you paste into the Claude Project | 20 |
| `AI-provenance-log.md` | one row per AI-assisted output | all |
| `sources.md` | DOIs of your inputs | 20, 21 |
| `inputs/` | your PDFs and data. **Never committed** (see `.gitignore`) | 20, 21 |
| `outputs/extraction/` | claim tables, method tables | 21 |
| `outputs/figure-scripts/` | reconstructed figure scripts | 22 |
| `outputs/agent-governance.md` | your four control points | 23 |
| `skills/` | Skills you write or adapt, one folder each. Rename `my-skill-name` and its `name:` field together | 17, 24 |
| `blueprints/` | introduction blueprints | 19 |
| `scripts/zip-skill.sh` | builds a correct Skill zip | 24 |

## Rules baked into this template

1. `inputs/` is ignored by git. Paywalled PDFs are not yours to redistribute and unpublished
   manuscripts should not end up in a repository. Record the DOI in `sources.md` instead.
2. No keys or tokens in the repo. Put API keys in your environment, never in a file here.
3. Zip files are build artefacts (`dist/`, ignored). The folder under `skills/` is the source.
4. Re-run nothing from memory: the prompt, the input and the model version go in the log.

## Start here

1. Edit `project-instructions.md`. Start from `supplementary/example-instructions.md` in the course repo.
2. Create a Claude Project, paste the instructions, attach the files from `inputs/`.
3. Add a first row to `AI-provenance-log.md`.
