# Lesson 2: Build a Workspace

**Outcome:** you have a working two-stage workspace that turns messy notes into a short weekly report.

**You pass when:** the checker reports 0 failed checks, and you can break the workspace on purpose and see the checker catch it.

**Needs:** a terminal. Claude Code for step 5 only.

## What

You will build `weekly-report`, a small example added for this lesson:

```
weekly-report/
├── CLAUDE.md                  Layer 0
├── CONTEXT.md                 Layer 1
├── _config/style.md           Layer 3, rules for every report
└── stages/
    ├── 01-facts/
    │   ├── CONTEXT.md         Layer 2, the contract
    │   ├── input/notes.md     Layer 4, this week's notes
    │   └── output/            Layer 4, the handoff
    └── 02-report/
        ├── CONTEXT.md
        └── output/
```

## Why

Writing one contract teaches more than reading ten. Two stages is the smallest size that has a handoff, and the handoff is where you get to step in.

Why not one stage? Because "what happened?" and "how do we say it?" are different jobs. Split them and you can fix a wrong fact before it turns into a well-written wrong sentence.

## How

Four decisions, in this order:

1. **Name the stages.** One job each. If a stage name needs the word "and", split it.
2. **Name the handoff file.** Stage 02 cannot be written until you know what stage 01 saves.
3. **Sort the context.** True for every report? Layer 3. Only true this week? Layer 4.
4. **Write the contracts.** Inputs, Process, Outputs, every time.

## Demonstration

Here is how stage 02 connects to stage 01. The handoff is one path that appears in two contracts:

| Contract | Section | Line |
|---|---|---|
| `01-facts/CONTEXT.md` | Outputs | Saves `output/facts.md` |
| `02-report/CONTEXT.md` | Inputs | Reads `../01-facts/output/facts.md` |

Stage 01 never mentions stage 02. References point one way only, which is Pattern 3 in the [conventions](../_core/CONVENTIONS.md).

## Hands-On Practice

**Step 1.** Create the folders. This goes in your home folder, outside the repo.

```bash
mkdir -p ~/icm-lab/weekly-report && cd ~/icm-lab/weekly-report
mkdir -p _config stages/01-facts/input stages/01-facts/output stages/02-report/output
touch stages/01-facts/output/.gitkeep stages/02-report/output/.gitkeep
```

**Step 2.** Add Layers 0, 1 and 3, plus this week's notes.

```bash
cat > CLAUDE.md <<'EOF'
# Weekly Report

Turns messy weekly notes into a short report. Read CONTEXT.md to find the right stage.

| Keyword | Action |
|---------|--------|
| `status` | List each stage. COMPLETE if its output/ has files other than .gitkeep, else PENDING |

Run one stage at a time. Stop after each one so the human can edit the output.
EOF

cat > CONTEXT.md <<'EOF'
# Weekly Report

| Task | Go To |
|------|-------|
| Pull the facts out of the notes | `stages/01-facts/CONTEXT.md` |
| Write the report | `stages/02-report/CONTEXT.md` |
EOF

cat > _config/style.md <<'EOF'
# Report Style

- Lead with the result, then the reason.
- At most 120 words.
- Plain words. No hype.
EOF

cat > stages/01-facts/input/notes.md <<'EOF'
mon - printer on 2nd floor dead again, ordered part ($84)
wed: finished moving the shared drive, everyone can log in
thurs. backup test FAILED twice, works after I freed up space
fri - Dana asked about new laptops, no answer yet
EOF
```

**Step 3.** Write the two contracts.

```bash
cat > stages/01-facts/CONTEXT.md <<'EOF'
# Stage 01: Facts

Pull the facts out of raw notes. Do not write the report.

## Inputs

| Source | File/Location | Section/Scope | Why |
|--------|--------------|---------------|-----|
| User | `input/notes.md` | Full file | This week's raw notes |

## Process

1. Read the notes
2. List each fact on its own line, tagged Done, Problem or Open
3. Keep every number and name exactly as written
4. Run the audit, fix anything that fails, then save

## Audit

| Check | Pass Condition |
|-------|---------------|
| Coverage | Every line of the notes has at least one fact |
| No additions | No fact appears that is not in the notes |

## Outputs

| Artifact | Location | Format |
|----------|----------|--------|
| Fact list | `output/facts.md` | One bullet per fact, tag first |
EOF

cat > stages/02-report/CONTEXT.md <<'EOF'
# Stage 02: Report

Turn the approved facts into a short report.

## Inputs

| Source | File/Location | Section/Scope | Why |
|--------|--------------|---------------|-----|
| Previous stage | `../01-facts/output/facts.md` | Full file | The approved facts |
| Config | `../../_config/style.md` | Full file | How reports should read |

## Process

1. Read the facts and the style rules
2. Write the report with three headings: Done, Problems, Open
3. Run the audit, fix anything that fails, then save

## Audit

| Check | Pass Condition |
|-------|---------------|
| Length | 120 words or fewer |
| Traceable | Every sentence matches a line in facts.md |

## Outputs

| Artifact | Location | Format |
|----------|----------|--------|
| Report | `output/report.md` | Markdown, three headings |
EOF
```

**Step 4.** Run the checker. Change the first line to where you cloned the repo.

```bash
ICM_REPO=~/interpretable-context-methodology
bash "$ICM_REPO/docs/check-workspace.sh" ~/icm-lab/weekly-report
```

**Step 5 (needs AI).** Open Claude Code in `~/icm-lab/weekly-report` and send these one at a time:

1. `Run stage 01.`
2. Open `stages/01-facts/output/facts.md` yourself. Change `$84` to `$48` and save.
3. `Run stage 02.`

## Verification

| Check | Pass condition |
|---|---|
| Structure | Last line of the checker reads `Failed checks: 0` |
| Status before running | Both stages say `PENDING` |
| Handoff, after step 5 | The report says `$48`, because stage 02 reads your edited file |
| Audit, after step 5 | `wc -w < stages/02-report/output/report.md` prints about 120 or less |

**Break it on purpose.** Rename the config file, then check again:

```bash
mv _config/style.md _config/tone.md
bash "$ICM_REPO/docs/check-workspace.sh" .
mv _config/tone.md _config/style.md
```

The middle command should print `FAIL  02-report: input files not found: ../../_config/style.md`.

If the report still says `$84`, the AI went back to the raw notes. Check that stage 02's Inputs table does not list `notes.md`.

## Cheat Sheet

- One job per stage. No "and" in the name.
- Decide the handoff file before you write either contract.
- The output path in stage N is the input path in stage N+1.
- Give every audit check a condition you can answer yes or no.

The blank templates are in [`_core/templates/`](../_core/templates/).

## What's Next

[Lesson 3: Run a full pipeline](lesson-3-run-a-full-pipeline.md). You will configure a shipped workspace and see `setup` at work.
