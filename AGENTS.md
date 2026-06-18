# AI Development OS — This Project

This project uses **AI Development OS v1.0** with **grill-first kickoff**.

## Config

Read `ai-dev-os.yaml` in this directory for paths and `work_id`.

## When the user says `start`, `new project`, or describes an idea

Follow **`/data/project/ai-development-system/docs/PROJECT-KICKOFF.md`** exactly.

### Required behavior

1. Run **`/grill-with-docs`** — **one question at a time**; include your recommendation each time
2. Update **`CONTEXT.md`** as terms are resolved (glossary only — no implementation detail)
3. Defer unknowns to **`docs/OPEN-QUESTIONS.md`**
4. After Q1–Q8: **5-line summary** → wait for user **`yes`**
5. Run **`PB-intake-classify`** silently (load 09+04+checklist internally) → **3-line INT summary**
6. Wait for **`Approve intake.`** — do not run discovery until user confirms
7. Offer discovery with **`yes` / `not yet`**

### Never

- Ask the user to read files under `/data/project/ai-development-system/playbooks/`
- Dump gate IDs (`H-INTAKE`) unless user asks
- Self-approve gates
- Skip grill on greenfield projects

### User approvals (plain English)

| User says | Gate |
|-----------|------|
| Approve intake. | H-INTAKE |
| Approve frame. | H-FRAME |
| Approve plan. | H-PLAN |

## Project idea (if provided at scaffold)

_(not set — agent will ask in Q1)_