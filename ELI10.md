# ELI10: What Is This Repo?

A plain-English tour. No technical background needed.

## What Is This?

It is a way to get an AI to do a big job in small, tidy steps, using nothing but folders and text files.

Picture a kitchen with one cook and a row of numbered counters.

- At **counter 1** the cook reads the recipe card, chops the vegetables and puts them on a tray.
- At **counter 2** the cook reads a different card, takes that tray and makes the soup.
- **Between counters, you can taste.** If the carrots are wrong, you fix the tray before the soup gets made.

In this repo the cook is the AI. Each counter is a numbered folder. The recipe card is a file called `CONTEXT.md`. The tray is a folder called `output/`.

The method is called **ICM**, short for Interpretable Context Methodology. "Context" means everything the AI has in front of it while it works. "Interpretable" means a person can open it and read it.

## Why Does It Exist?

**One giant instruction goes badly.** Hand someone 40 pages at once and they miss things. The [README](README.md) says AI has the same problem: too much on the table, and it loses track of what matters.

**The usual fix is a lot of software.** People build teams of AI helpers and write code to manage them. The README says those tools are good, but heavier than many jobs need.

ICM's answer is to give one AI only the pages it needs for the step it is on. If you can edit a text file, you can change how the work gets done.

## How Does It Work?

```mermaid
flowchart LR
    You([You]) -->|a topic or your notes| S1
    S1["01 folder<br/>reads its card,<br/>does one job"] -->|output file| C1{You check it.<br/>Edit if needed}
    C1 --> S2["02 folder<br/>reads its card<br/>and your edited file"]
    S2 -->|output file| C2{You check it}
    C2 --> S3["03 folder<br/>finishes the job"]
```

1. You open a workspace folder with an AI helper such as Claude Code.
2. You type `setup` once and answer questions about your style, your colors and your audience.
3. You give it something to work on.
4. The AI goes to folder 01, reads the card, does that one job and saves a file.
5. You read the file. Change anything you like.
6. The AI goes to folder 02 and starts from your changed file, not its own first try.
7. Repeat until the last folder.

Every recipe card answers the same three questions: what do I read, what do I do, and what do I save?

## What Is in the Box?

Four ready-made workspaces, plus the rule book.

| Folder | What it makes | Steps |
|---|---|---|
| [`workspaces/script-to-animation`](workspaces/script-to-animation/) | An idea turned into a script, a plan and animation code | 3 |
| [`workspaces/course-deck-production`](workspaces/course-deck-production/) | Messy notes and PDFs turned into PowerPoint lessons | 5 |
| [`workspaces/voice-driven-animation`](workspaces/voice-driven-animation/) | A narrated video, timed to the recorded voice | 5 |
| [`workspaces/workspace-builder`](workspaces/workspace-builder/) | A brand new workspace for your own kind of job | 5 |
| [`_core`](_core/) | The rules and blank templates that all of them follow | none |

## What Runs Where?

- **On your computer:** the folders, the files and the AI helper app.
- **At the AI company:** the thinking. Whatever the AI reads gets sent there, so keep passwords and private data out of these folders. (That is how cloud AI helpers work in general. This repo does not spell it out.)
- **Extra tools, for some workspaces only:** the video ones use Remotion, and the narrated one also pays ElevenLabs for a voice. The PowerPoint one runs bundled scripts.

There is no server to set up and no database.

## What Information Moves Through It?

Two kinds, and telling them apart is most of the trick.

| Kind | Kitchen version | Real version | Changes? |
|---|---|---|---|
| House rules | The sign on the wall: "we never use peanuts" | Style guides, colors, checklists | Rarely |
| Today's work | The tray moving down the line | Your notes, the draft, the final file | Every time |

## What Can Go Wrong?

| What you see | Look here first |
|---|---|
| The result is off, but the steps before it looked fine | That step's `CONTEXT.md`: are the instructions clear? |
| The result repeats a mistake you already saw earlier | The previous `output/` file: fix it there, then rerun the next step |
| The writing sounds nothing like you | The house rules, such as `brand-vault/voice-rules.md` |
| You see `{{WORDS_IN_BRACES}}` in a result | Setup did not finish. Type `setup` again |
| The AI says a file is missing | The Inputs table in that step's `CONTEXT.md` |

**One honest limit:** the folders are instructions, not locks. The AI follows the card because it was told to. Nothing in this repo physically stops it from reading something else, so your check between steps matters. (That is my reading of the repo: it holds text files and helper scripts, with no code that enforces the steps.)

**Skip ICM** when many people need it at the same moment, when several AIs must talk back and forth live, or when software has to choose the next step by itself. The README lists those three as bad fits.

## Words You Will Meet

| Word | Meaning |
|---|---|
| Workspace | One folder that holds everything for one kind of job |
| Stage | One numbered step inside it |
| Contract | The recipe card: Inputs, Process, Outputs |
| Checkpoint | A planned pause where you choose the direction |
| Audit | A checklist the AI runs on its own work before saving |
| Token | A small chunk of text, the unit AI reading is measured in |
| MWP | Model Workspace Protocol, an older name for ICM that many files here still use |

## Where Do I Look Next?

- **Play with it:** [`docs/icm-interactive.html`](docs/icm-interactive.html). Download it and open it in a browser.
- **Learn it step by step:** [`docs/README.md`](docs/README.md)
- **Look something up:** [`docs/cheat-sheet.md`](docs/cheat-sheet.md)
- **Read the full rules:** [`_core/CONVENTIONS.md`](_core/CONVENTIONS.md)

ICM was created by Jake Van Clief. This page explains the files in this repo and is not part of his original text.
