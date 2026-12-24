# Lesson 1: Read a Workspace

**Outcome:** you can open any ICM workspace and say which files the AI loads at a given stage, and why.

**You pass when:** your two byte counts match the ones in Verification, and you can answer the three questions without scrolling up.

**Needs:** a terminal. No AI.

## What

A workspace is a folder that tells an AI how to do one kind of job. The AI reads it in five layers, from "where am I?" down to today's work, and stops when it has enough.

| Layer | File | Question it answers | Kitchen version |
|---|---|---|---|
| 0 | `CLAUDE.md` | Where am I? | The name over the door |
| 1 | `CONTEXT.md` | Where do I go? | The list of counters |
| 2 | `stages/01-name/CONTEXT.md` | What do I do? | The recipe card |
| 3 | `references/`, `shared/`, `skills/`, a config folder | What rules apply? | The house rules |
| 4 | `output/` and your source material | What am I working with? | The tray |

## Why

Two reasons, both from the [README](../README.md).

- **Focus.** It says the total for a stage is typically 2,000 to 8,000 tokens, against 30,000 to 50,000 when everything goes into one prompt.
- **Finding faults.** When a stage goes wrong, its instructions and its inputs are files you can open.

Layers 3 and 4 are kept apart because the AI should use them differently. Layer 3 is rules to obey. Layer 4 is material to transform.

## How

Layer 2 is the control point. Every stage contract has an Inputs table, and that table is the loading list. Read it one row at a time:

| Column | Tells you |
|---|---|
| Source | What kind of file it is |
| File/Location | Where it is, counted from the stage folder |
| Section/Scope | How much of it to read |
| Why | What it is for |

Paths start from the stage folder. So `../../brand-vault/voice-rules.md` means up out of `01-script`, up out of `stages`, then into `brand-vault`.

## Demonstration

Here are three rows from `workspaces/script-to-animation/stages/01-script/CONTEXT.md`:

```markdown
| User | (conversation) | Topic or content idea | The starting point |
| Brand vault | `../../brand-vault/identity.md` | "One-Sentence Brand" and "Audience" | Know who you are writing for |
| Reference | `references/hook-system.md` | Full file | Hook patterns and examples |
```

Read aloud, that is:

1. Take the topic from the chat. That is Layer 4, today's work.
2. Open `identity.md`, but read only two sections. That is Layer 3.
3. Open `hook-system.md` and read all of it. Also Layer 3.

Now look at what is missing. The Remotion coding skill is not in the table, because writing a script does not need it.

## Hands-On Practice

**Step 1.** From the repo root, print the loading list for stage 01:

```bash
cd workspaces/script-to-animation
sed -n '/^## Inputs/,/^## Process/p' stages/01-script/CONTEXT.md
```

**Step 2.** Measure what that stage loads, Layers 0 to 3:

```bash
(cd stages/01-script && cat ../../CLAUDE.md ../../CONTEXT.md CONTEXT.md \
  ../../brand-vault/voice-rules.md ../../brand-vault/identity.md \
  references/*.md ../../shared/platform-specs.md | wc -c)
```

**Step 3.** Measure every Markdown file in the workspace:

```bash
find . -name '*.md' -exec cat {} + | wc -c
```

**Step 4.** Divide each number by 4 for a rough token count. Four bytes per token is a rule of thumb for English, not an exact measure.

**Step 5.** Do it again for `stages/02-spec`. List its input files on paper before you look at the numbers on the [interactive page](icm-interactive.html).

## Verification

| Check | Pass condition |
|---|---|
| Stage 01 size | 23,498 bytes, about 5,900 tokens |
| Whole workspace | 165,577 bytes, about 41,400 tokens |
| The point | Stage 01 loads about 14% of the workspace |

The stage figure counts whole files. Several rows ask for only part of a file, so the real load should be smaller.

Answer these without looking:

1. Which layer decides what gets loaded from the layers below it?
2. You want every script to stop using exclamation marks. Which layer do you edit?
3. You want this one script to open with a different line. Which layer do you edit?

<details>
<summary>Answers</summary>

1. Layer 2, the stage contract.
2. Layer 3. It is a rule for every run, so it belongs in `brand-vault/voice-rules.md`.
3. Layer 4. Edit the script in `stages/01-script/output/`.

</details>

## Cheat Sheet

- `CLAUDE.md`, then `CONTEXT.md`, then the stage `CONTEXT.md`, then only what its Inputs table lists.
- Change every run: edit Layer 3. Change this run: edit Layer 4.
- Input paths count from the stage folder.

## What's Next

[Lesson 2: Build a workspace](lesson-2-build-a-workspace.md). You will write the contracts yourself.
