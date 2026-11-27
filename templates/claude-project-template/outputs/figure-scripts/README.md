# Figure scripts

Every script in this folder must:

- set a random seed at the top;
- run top to bottom in a fresh session, with no manual steps;
- use relative paths from the project root;
- print `sessionInfo()` (R) or package versions (Python) at the end;
- mark any generated data as SYNTHETIC in a header comment.

Record the environment in `requirements.txt` (Python) or via `renv` (R).
