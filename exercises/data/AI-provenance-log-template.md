# AI provenance log — <names> — <date>

Session: Claude Desktop for scholarly work (3 h, team & group leaders)

One row per AI-assisted output. If you cannot fill a column, that gap is the finding.

| Date | Model / version | Exercise | Input files (name + DOI or hash) | Prompt (verbatim or file path) | Output artefact | Verified against source | Residual risk |
|---|---|---|---|---|---|---|---|
|  |  | 20 — Project setup |  | `project-instructions.md` |  |  |  |
|  |  | 21 — Extraction |  |  | `outputs/claims.csv` | x of y rows checked |  |
|  |  | 22 — Figure → script |  |  | `outputs/figure.R` + seed | script runs from clean session |  |
|  |  | 23 — Agents |  |  | `outputs/methods-comparison.md` | 2 rows checked |  |
|  |  | 24 — Skill install | skill + version | — | installed skill | trigger test passed |  |
|  |  | 19 — Intro blueprint | source list | one-sentence claim | `outputs/intro-blueprint.md` | paragraphs accepted: |  |

## The three rules

1. A result you cannot regenerate is a result you cannot publish. Prompts and inputs are research
   materials — store them next to the data, under version control.
2. The model is a drafting instrument, not a source. Every number, claim and citation is checked
   against the original.
3. Non-determinism is real. Pin down what must be stable (script, extracted table, outline structure);
   treat the prose as variable.
