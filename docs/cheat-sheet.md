# ICM Cheat Sheet

One page to keep open. The full rules are in [`_core/CONVENTIONS.md`](../_core/CONVENTIONS.md).

## The Five Layers

| Layer | File | Question | Edit it to change |
|---|---|---|---|
| 0 | `CLAUDE.md` | Where am I? | The map and the keywords |
| 1 | `CONTEXT.md` | Where do I go? | Which task goes to which stage |
| 2 | `stages/NN-name/CONTEXT.md` | What do I do? | One step's instructions and loading list |
| 3 | `references/`, `shared/`, `skills/`, config folder | What rules apply? | Every future run |
| 4 | `output/`, source material | What am I working with? | This run only |

## Copy-and-Paste Stage Contract

```markdown
# Stage 01: Name

One sentence: what this stage does.

## Inputs

| Source | File/Location | Section/Scope | Why |
|--------|--------------|---------------|-----|
| Previous stage | `../00-name/output/file.md` | Full file | What to work from |

## Process

1. One concrete action per step
2. Run the audit, fix anything that fails, then save

## Outputs

| Artifact | Location | Format |
|----------|----------|--------|
| Name | `output/topic-slug-type.md` | What it looks like |
```

Creative stage? Add a Checkpoints table and an Audit table. The version with instructions is [`stage-context-template.md`](../_core/templates/stage-context-template.md).

## Is ICM the Right Tool?

| Good fit | Bad fit |
|---|---|
| Steps run in order | Several AIs must talk back and forth live |
| A person should check each step | Many users hit it at the same moment |
| You repeat the job with new input | Software must pick the next step by itself |

## Where to Fix a Problem

| Symptom | Fix |
|---|---|
| Wrong this time only | Edit the file in `output/`, rerun the next stage |
| Wrong every time | Edit the reference file or the contract |
| Output ignores a rule | Check that the rule's file and section are in the Inputs table |
| Output drifts off topic | Load less. Name sections, not whole files |
| `{{BLANKS}}` in the output | Run `setup` again |

## The Rules People Break Most

These are my picks from the conventions.

- `CONTEXT.md` stays at 80 lines or fewer. Reference files stay at 200 or fewer.
- `CONTEXT.md` points to content. It does not hold content.
- Every fact lives in one file. Others link to it.
- If A points to B, B does not point back to A.
- The AI learns from reference files, never from old outputs.
- Folder and file names are `lowercase-with-hyphens`. Stages start with `01-`, `02-`.

## Commands

| Do this | With this |
|---|---|
| Configure a workspace | Type `setup` in Claude Code, inside a copy of the workspace |
| See progress | Type `status` in Claude Code |
| See progress without AI | `bash docs/check-workspace.sh workspaces/script-to-animation` |
| List what a stage loads | `sed -n '/^## Inputs/,/^## Process/p' CONTEXT.md` |
| Find leftover blanks | `grep -rn '{{' --include='*.md' .` |
| Start a fresh run | `find stages/*/output -mindepth 1 ! -name .gitkeep` lists what to clear |

After setup, `{{` still appears in `setup/questionnaire.md`, which is normal. In `workspace-builder` it also appears in files that explain the syntax.

## Gotchas in This Repo

Found by reading and testing commit `02ba5d8` on December 24, 2026.

| What you will notice | What to know |
|---|---|
| `voice-driven-animation` is missing from the lists in `README.md` and `CLAUDE.md` | It exists and passes the structure checks |
| Files say MWP, Model Workspace Protocol | The older name for ICM. Same thing |
| The README says stage outputs can be committed | `.gitignore` skips them. Use `git add -f` on the files you want to keep |
| The README says the builder saves to `workspaces/your-workspace/` | Its contracts save to `stages/03-scaffolding/output/`. Move the folder yourself |
| Suggested sizes look small | The guide says about 800 tokens for `CLAUDE.md` and 200 to 500 for a stage contract. By the 4-bytes-a-token rule, the shipped ones run about 850 to 1,120 and 440 to 1,140 |
| Two course deck stages look heavy | Stages 03 and 04 list the large `pptx` skill, about 11,000 and 15,300 tokens if read whole. Some rows ask for only part of a file |
| The voice workspace asks for content pillars and project shape | No file has a blank for those answers (questions 8 and 16) |
| Bundled skills have their own licenses | Read `skills/*/LICENSE.txt` before you share a workspace. The `pptx` one is not MIT and restricts copying |
| `workspace-builder` reads from `/_core/` | Run it inside this repo. A copy on its own cannot find those files |
