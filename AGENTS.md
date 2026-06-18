# AI Development OS — This Project

This project **always** uses **AI Development OS v1.0**. Every task — features, enhancements, bugs, refactors, docs — goes through the OS workflow. No ad-hoc code without a work record.

## Config

Read `ai-dev-os.yaml` for paths and the active `work_id`.

| Path | Purpose |
|------|---------|
| `ai-dev-os.yaml` | Project binding, active work_id |
| `CONTEXT.md` | Domain glossary only (no implementation detail) |
| `work/` | All OS artifacts (intake, feature, ADR, etc.) |
| `docs/adr/` | Architecture decision records |
| `AI_DEV_OS_HOME` | `/Users/imran/Documents/projects/ai-development-system` |

Flow reference: `AI_DEV_OS_HOME/docs/PROJECT-KICKOFF.md` and `AI_DEV_OS_HOME/docs/GETTING-STARTED.md`.

---

## Default behavior (every request)

When the user asks for **anything** on this codebase:

1. **Check active work** — read `ai-dev-os.yaml` → `work_id` and `work/WR-*.md`
2. **Classify** — new work item vs continuation of current `work_id`
3. **New work item** → allocate next `WR-00N`, write `work/intake/WR-00N.md` + `work/WR-00N.md`, update `ai-dev-os.yaml`
4. **Intake first** — run `PB-intake-classify` silently → **3-line INT summary** → wait for **`Approve intake.`**
5. **Gates in order** — never skip ahead; never self-approve
6. **Implement** — load **`/tdd`**; vertical slices per ISS; update `work/feature/` or issues
7. **Document** — ADRs for cross-cutting decisions; update PRD/ARCH when scope touches them
8. **Verify** — `flutter analyze` + `flutter test` before asking to approve implement/ship

### New work item vs continuation

| Situation | Action |
|-----------|--------|
| New feature, enhancement, bug, or unrelated ask | New `WR-00N` (increment highest in `work/`) |
| User says "continue WR-003" or gate approval on current work | Stay on `ai-dev-os.yaml` `work_id` |
| Trivial typo in docs only | `WF-DOCS` — still needs intake, can be lightweight |

---

## Kickoff (greenfield only)

When the user says `start`, `new project`, or describes a greenfield idea:

1. Run **`/grill-with-docs`** — **one question at a time**; include your recommendation
2. Update **`CONTEXT.md`** as terms resolve (glossary only)
3. Defer unknowns to **`docs/OPEN-QUESTIONS.md`**
4. After Q1–Q8: **5-line summary** → wait for **`yes`**
5. Intake → **`Approve intake.`** → offer discovery **`yes` / `not yet`**

Skip full grill on **existing-project** enhancements when scope is clear from code + request (light intake is enough).

---

## Existing project (brownfield — default)

This repo is **existing project** mode. For any new ask:

1. Explore codebase + read `CONTEXT.md` and relevant `work/` artifacts
2. Write intake (`work/intake/WR-00N.md`) — classify workflow (typically `WF-FEATURE`, `WF-BUGFIX`, `WF-ENHANCEMENT`)
3. Present **3-line INT summary** → wait for **`Approve intake.`**
4. Discovery if needed → **`Approve frame.`**
5. Feature spec / plan → **`Approve plan.`**
6. Implement with **`/tdd`** → **`Approve implement.`**
7. Verify → **`Approve ship.`** / **`Looks good.`**

---

## User approvals (plain English)

| User says | Gate |
|-----------|------|
| Approve intake. | H-INTAKE |
| Approve frame. | H-FRAME |
| Approve plan. | H-PLAN |
| Approve decompose. | H-DECOMPOSE |
| Approve implement. | H-IMPLEMENT |
| Approve ship. / Looks good. | H-SHIP |

Do not dump gate IDs unless the user asks.

---

## Never

- Implement code before intake exists for the active `work_id` (retroactive docs OK if user already had code landed — then intake + spec immediately)
- Ask the user to read `ai-development-system/playbooks/`
- Self-approve gates
- Skip `work/` artifacts for shipped changes
- Put implementation detail in `CONTEXT.md`
- Bypass OS because a task "seems small"

---

## Active work

| work_id | Status | Summary |
|---------|--------|---------|
| WR-001 | scaffold_complete | MVP bootstrap + live scores |
| WR-002 | complete | Country filter |
| WR-003 | implement_complete | Glass morphism UI — intake + plan approved; verify pending |

Current `work_id` in `ai-dev-os.yaml`: **WR-003**