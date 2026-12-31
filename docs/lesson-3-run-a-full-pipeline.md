# Lesson 3: Run a Full Pipeline

**Outcome:** you can configure a shipped workspace with `setup`, steer it at a checkpoint, and start building a workspace for your own job.

**You pass when:** setup leaves no unfilled placeholders, and an edit you make in stage 01 shows up in stage 02.

**Needs:** Claude Code. The AI steps here were not run while writing this lesson, so your wording will differ. The pass conditions still hold.

## What

You will run the first two stages of `course-deck-production`. It is a good first choice: setup is five questions, and stages 01 and 02 only make text files, so there is nothing to install.

You will meet three things that Lesson 2 left out:

| Thing | What it does |
|---|---|
| `setup` | Asks questions once, then writes your answers into the files |
| Checkpoint | Stops the AI partway so you can choose |
| Metadata file | Carries course name, audience and session count from stage to stage |

## Why

The repo calls this "configure the factory, not the product". Your name, colors and fonts stay the same for every course, so you answer once. The topic changes each time, so the first stage asks for it on every run.

## How

`setup` works by swapping text. Files ship with blanks such as `{{PRODUCER_NAME}}`. The questionnaire maps each question to its blanks and to the files that hold them. The AI asks, replaces, then searches for leftovers.

```mermaid
flowchart LR
    Q["setup/questionnaire.md<br/>5 questions"] --> A["Your answers"]
    A --> F1["shared/producer-identity.md"]
    A --> F2["design-system/palette.md"]
    A --> F3["design-system/typography.md"]
    F1 --> Z["No {{BLANKS}} left"]
    F2 --> Z
    F3 --> Z
```

**Always run `setup` in a copy.** It overwrites the blanks, so running it in the repo turns the shared template into your personal version.

## Demonstration

One question from the questionnaire, and where its answer lands:

| Question | Blank | File | After setup |
|---|---|---|---|
| Q1: What name or organization should appear on the decks? | `{{PRODUCER_NAME}}` | `shared/producer-identity.md` | `- **Name/organization:** Acme Training Co.` |

## Hands-On Practice

**Step 1.** Make your copy and count the blanks. Change the first line to where you cloned the repo.

```bash
ICM_REPO=~/interpretable-context-methodology
mkdir -p ~/icm-lab
cp -R "$ICM_REPO/workspaces/course-deck-production" ~/icm-lab/my-course
cd ~/icm-lab/my-course
bash "$ICM_REPO/docs/check-workspace.sh" .
```

It should report 3 files with unfilled placeholders and 0 failed checks.

**Step 2.** Open Claude Code in that folder and type `setup`. Answer all five questions in one message. For example:

```
1. Acme Training Co.  2. Classic Blue  3. Arial / Arial
4. My own notes  5. From scratch
```

**Step 3.** Start a small course. Paste a page of your own notes, or anything you know well, and send:

```
Start a new course from the notes below. Run stage 01 only.
Audience: beginners. Sessions: 2. Session length: 30 minutes.
```

**Step 4.** The contract puts a checkpoint in stage 01. The AI should show you the extracted content and ask what is missing before it saves. Tell it to change one thing.

**Step 5.** Open the file ending in `-extraction.md` in `stages/01-extraction/output/`. Rename one chunk's title to something you will recognize, such as `Purple Elephant Rule`. Save.

**Step 6.** Send `Run stage 02.` Then look for your edit:

```bash
grep -ril "purple elephant" stages/02-curriculum/output/
```

**Step 7.** Plan your own workspace. In a terminal, `cd` to `workspaces/workspace-builder` in the repo, open Claude Code and type `setup`. It asks four questions: the domain, the workflow in one sentence, who will use it, and roughly how many stages. Good candidates are jobs you repeat, that run in order, and that you would want to check partway.

## Verification

| Check | Pass condition |
|---|---|
| Setup finished | The checker says `Files with unfilled {{PLACEHOLDERS}}: 0` |
| Checkpoint worked | The AI asked before saving stage 01 |
| Progress | The checker shows stages 01 and 02 as `COMPLETE` |
| Your edit traveled | The `grep` in step 6 prints a file name |

If step 6 prints nothing, open the curriculum file before you blame the pipeline. The AI may have used the chunk under other words.

## Cheat Sheet

- Copy the workspace, then `setup`, then run one stage at a time.
- Clear the `output/` folders before a new run, but keep each `.gitkeep`.
- A mistake that comes back every run belongs in a reference file. A mistake in one run belongs in `output/`.
- When the builder finishes, your new workspace is in its `stages/03-scaffolding/output/`. Move it to `workspaces/your-name/` yourself. No stage says to do it.

## What's Next

- Keep the [cheat sheet](cheat-sheet.md) open while you build.
- Finish the builder's five stages, then run the [checker](check-workspace.sh) on the result.
- To share a workspace with the original project, follow the PR checklist in the [README](../README.md#pr-checklist).
