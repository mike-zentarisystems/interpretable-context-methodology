# Learn ICM: Start Here

Three short lessons take you from reading a workspace to building one. New to the idea? Read [ELI10.md](../ELI10.md) first.

## The Path

```mermaid
flowchart LR
    E["ELI10<br/>get the idea"] --> I["Interactive page<br/>try the idea"]
    I --> L1["Lesson 1<br/>read a workspace"]
    L1 --> L2["Lesson 2<br/>build a small one"]
    L2 --> L3["Lesson 3<br/>run a real one"]
    L3 --> C["Cheat sheet<br/>keep it open"]
```

| Step | You finish able to | You pass when | Needs AI? |
|---|---|---|---|
| [ELI10](../ELI10.md) | Explain ICM to someone else | You can say what a stage, a contract and an output are without looking | No |
| [Interactive page](icm-interactive.html) | See an edit travel down the pipeline | You score 5 of 6 on the quiz | No |
| [Lesson 1: Read a workspace](lesson-1-read-a-workspace.md) | Say exactly which files a stage loads | Your two numbers match the lesson's | No |
| [Lesson 2: Build a workspace](lesson-2-build-a-workspace.md) | Make a two-stage workspace from scratch | The checker reports 0 failed checks | Only for the last step |
| [Lesson 3: Run a full pipeline](lesson-3-run-a-full-pipeline.md) | Configure and run a shipped workspace, then plan your own | Your edit in stage 01 shows up in stage 02 | Yes |

## Reference

| File | Use it when |
|---|---|
| [cheat-sheet.md](cheat-sheet.md) | You need a rule, a template, a command or a known gotcha |
| [check-workspace.sh](check-workspace.sh) | You want to check a workspace's structure in one command |

## What You Need

- A copy of this repo.
- A terminal with bash. macOS and Linux have one. On Windows, use WSL or Git Bash.
- [Claude Code](https://docs.anthropic.com/en/docs/claude-code) for the steps marked "Needs AI".

GitHub shows the HTML page as source code. To use it, download the file and open it in a browser. It is one file and works offline.

## How Far to Trust These Docs

- They were written on December 24, 2026 against commit `02ba5d8`. Numbers such as file sizes will drift as the repo changes.
- Every command in the lessons was run on Linux. The steps that need an AI were not run, so the lessons say what the contracts ask for, not what a model is sure to write.
- Statements the repo does not make itself are marked "inferred" or "added for this lesson".
- `_core/CONVENTIONS.md` is the source of truth. If a lesson disagrees with it, the conventions win.

The method, workspaces and conventions are Jake Van Clief's work, under the repo's [MIT license](../LICENSE). The paper is [arXiv 2603.16021](https://arxiv.org/abs/2603.16021), by Van Clief and David McDermott. These lessons are an independent addition.
