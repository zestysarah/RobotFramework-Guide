# Continuous Knowledge Factory — Review Package (PR #5 · Part 2)

**Status:** ⏸ Awaiting human approval — **do not merge without Maya Chen**  
**Factory command:** `/update-docs`  
**Submitted by:** Jordan Lee (new ACME engineer)  
**Date:** 2026-07-14  
**Parent story:** [PR #5](https://github.com/zestysarah/RobotFramework-Guide/pull/5) — Part 1 = first contribution readiness template; **Part 2 = this factory package**

---

## Two beats on one PR (demo narrative)

| Beat | What to show | Artifact |
|------|----------------|----------|
| **1. First contribution** | New engineer ships code safely with a filled readiness gate | [`docs/pr-readiness-template.md`](pr-readiness-template.md) |
| **2. Continuous Knowledge Factory** | Same engineer’s `namespace.py` change makes docs stale → `/update-docs` → Maya Chen | **This file** |

```text
Jordan — first ACME contribution
        │
        ├─► Part 1: PR readiness template (Pass) ── ships keyword import-hint story
        │
        └─► Part 2: /update-docs ── Continuous Knowledge Factory
                    │
                    ▼
              Living docs updated for ACME
                    │
                    ▼
              Maya Chen reviews before merge
```

> **Jordan:** “I made my first contribution with the readiness template. Because I changed `namespace.py`, onboarding would have gone stale — the Knowledge Factory is how ACME’s docs catch up. Maya Chen still has to approve.”

---

## Trigger (why the factory woke up)

| Field | Value |
|-------|-------|
| **Code change** | `src/robot/running/namespace.py` → `_raise_no_keyword_found()` |
| **What shipped** | Additive import-hint suffix when there is no “Did you mean” match |
| **First-contribution gate** | [`docs/pr-readiness-template.md`](pr-readiness-template.md) (PR #5 · Part 1) |
| **This factory package** | PR #5 · Part 2 — living docs sync only |
| **Acceptance proof** | `python atest/run.py atest/robot/keywords/keyword_recommendations.robot` → **53 passed** |

---

## What knowledge just became stale

| Stale / at-risk knowledge | Where it lived | Why it’s wrong after `namespace.py` |
|---------------------------|----------------|-------------------------------------|
| Generic FAIL ends at `No keyword with name '…' found.` | Older mental model / docs that stop at the base string | Runtime now **appends** import-hint guidance when recommendations are empty |
| “Message change = rewrite the base string” | Instinct when editing errors | Blast radius: 100+ atests assert the base substring — must stay **additive** (`docs/testing-guide.md`) |
| Change-log said **23** testdata cases | `docs/doc-change-log.md` (2026-07-09 entry) | Out of date vs testing-guide (~**130** no-recommendation expectations) |
| Worked example stopped at code/tests only | `docs/onboarding.md` | Missing **first contribution → `/update-docs` → Maya Chen** handoff |
| Architecture “last reviewed” lag | `docs/architecture.md` | Must stay tied to current `_raise_no_keyword_found()` behavior |

**Still accurate (VERIFY — no rewrite needed):**
- `docs/module-guide.md` snippet for import-hint suffix
- `docs/testing-guide.md` FAIL example + 53-pass command
- `docs/architecture.md` resolution flow (import-hint branch)

---

## Impact analysis

| Changed file (code) | Impacted living docs | Action |
|---------------------|----------------------|--------|
| `src/robot/running/namespace.py` | `docs/architecture.md` | **UPDATE** — bump last-reviewed; cross-link factory package |
| `src/robot/running/namespace.py` | `docs/module-guide.md` | **VERIFY / SKIP** — snippet already matches code |
| `src/robot/running/namespace.py` | `docs/testing-guide.md` | **VERIFY / SKIP** — FAIL text + 53 passed already correct |
| `src/robot/running/namespace.py` | `docs/onboarding.md` | **UPDATE** — worked example + CKF handoff after first contribution |
| (factory process) | `docs/doc-change-log.md` | **UPDATE** — fix stale “23 cases”; log Part 1 + Part 2 |
| (factory artifact) | `docs/ckf-pr6-namespace-import-hint-review.md` | **ADD** — this review package (Part 2 of PR #5) |

**Official User Guide (`doc/userguide/`):** **NOTE** — optional later upstream PR; living `docs/` is enough this cycle.

---

## Who must review before this ships

| Role | Person | Why |
|------|--------|-----|
| **Phase 1 documentation owner** | **Maya Chen** | Required on living-doc updates — no auto-merge |
| Code maintainer | PR #5 Part 1 / `namespace.py` worked example | Docs must not invent different message text |
| QA (consult) | Keyword messaging suite | Confirm **53 passed** + additive-suffix blast-radius rule |
| DevOps (consult) | CI path filters | Expect `acme-onboarding-validation.yml` on `docs/**` |

---

## Documentation update summary (PR-ready)

### Trigger
- Branch: `docs/pr-readiness-template`
- GitHub: [PR #5](https://github.com/zestysarah/RobotFramework-Guide/pull/5) (Part 1 template + Part 2 factory)
- Code paths: `src/robot/running/namespace.py`, keyword_recommendations atest

### Changes (plain language)
- Jordan’s first contribution used the readiness template (Part 1).
- His `namespace.py` import-hint made “error ends at the base sentence” stale.
- Part 2 is the Continuous Knowledge Factory closing that loop for ACME docs.
- **Maya Chen** must approve before living docs merge.

### Reviewer
**Maya Chen** (Phase 1 human reviewer)

### Human approval
**Required:** Yes — do not merge docs without Maya Chen’s approval

### Checklist
- [x] First-contribution template (Part 1) linked
- [x] Onboarding CKF handoff drafted
- [x] Test commands verified (`53 passed` / import-hint text)
- [x] No duplication of `doc/userguide/`
- [x] `doc-change-log.md` entry drafted
- [ ] **Human approval received (Maya Chen)**

---

## Verification Jordan already ran

```bash
python atest/run.py atest/robot/keywords/keyword_recommendations.robot
# 53 tests, 53 passed
```

```text
No keyword with name '<name>' found. Verify the keyword name and that required libraries or resource files are imported.
```

---

## Ask

**Maya Chen — approve Part 2 (Continuous Knowledge Factory) of PR #5 so ACME living docs can ship with Jordan’s first contribution story?**

Related: [`pr-readiness-template.md`](pr-readiness-template.md) · `/update-docs` · `@living-knowledge`
