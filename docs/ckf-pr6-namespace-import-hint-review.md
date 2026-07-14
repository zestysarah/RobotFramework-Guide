# Continuous Knowledge Factory — Review Package (PR #6)

**Status:** ⏸ Awaiting human approval — **do not merge without Maya Chen**  
**Factory command:** `/update-docs`  
**Submitted by:** Jordan Lee (new ACME engineer)  
**Date:** 2026-07-14

---

## Trigger (why the factory woke up)

| Field | Value |
|-------|-------|
| **Code change** | `src/robot/running/namespace.py` → `_raise_no_keyword_found()` |
| **What shipped** | Additive import-hint suffix when there is no “Did you mean” match |
| **Code / readiness PR** | [#5](https://github.com/zestysarah/RobotFramework-Guide/pull/5) — Jordan’s first code ship (SDLC readiness) |
| **This doc PR** | **#6** — Continuous Knowledge Factory sync (living docs only) |
| **Acceptance proof** | `python atest/run.py atest/robot/keywords/keyword_recommendations.robot` → **53 passed** |

```text
Jordan ships code (PR #5 / namespace.py)
        │
        ▼
   /update-docs  ← Continuous Knowledge Factory
        │
        ▼
 Living docs impact map (repository-conventions.mdc)
        │
        ▼
 Review package (this file) → Maya Chen → merge PR #6
```

> **Jordan:** “I changed `namespace.py` so missing-keyword FAILs tell people to check Library/Resource imports. PR #5 covers the engineering gate. This package is the Knowledge Factory follow-up — onboarding can’t stay on the old message.”

---

## What knowledge just became stale

| Stale / at-risk knowledge | Where it lived | Why it’s wrong after `namespace.py` |
|---------------------------|----------------|-------------------------------------|
| Generic FAIL ends at `No keyword with name '…' found.` | Older mental model / any doc that stops at the base string | Runtime now **appends** import-hint guidance when recommendations are empty |
| “Message change = rewrite the base string” | Instinct when editing errors | Blast radius: 100+ atests assert the base substring — must stay **additive** (`docs/testing-guide.md`) |
| Change-log said **23** testdata cases | `docs/doc-change-log.md` (2026-07-09 entry) | Out of date vs testing-guide (~**130** no-recommendation expectations across `atest/testdata/`) |
| Worked example stopped at code/tests only | `docs/onboarding.md` | Missing the **code PR → `/update-docs` → Maya Chen doc PR** handoff (this factory loop) |
| Architecture “last reviewed” lag | `docs/architecture.md` | Keyword-resolution section must stay tied to current `_raise_no_keyword_found()` behavior |
| First-contributor readiness not linked from worked example | `docs/onboarding.md` | Engineers need the PR #5 SDLC gate + this PR #6 docs path |

**Still accurate (VERIFY — no rewrite needed):**
- `docs/module-guide.md` snippet for import-hint suffix (lines ~35–46)
- `docs/testing-guide.md` FAIL example + 53-pass command
- `docs/architecture.md` resolution flow (import-hint branch)

---

## Impact analysis

| Changed file (code) | Impacted living docs | Action |
|---------------------|----------------------|--------|
| `src/robot/running/namespace.py` | `docs/architecture.md` | **UPDATE** — bump last-reviewed; confirm resolution flow |
| `src/robot/running/namespace.py` | `docs/module-guide.md` | **VERIFY / SKIP rewrite** — snippet already matches code |
| `src/robot/running/namespace.py` | `docs/testing-guide.md` | **VERIFY / SKIP rewrite** — FAIL text + 53 passed already correct |
| `src/robot/running/namespace.py` | `docs/onboarding.md` | **UPDATE** — worked example + CKF handoff (PR #5 → PR #6) |
| `atest/testdata/**` + `atest/robot/keywords/keyword_recommendations.robot` | `docs/testing-guide.md` | **VERIFY** — two-layer pattern + blast-radius note |
| (factory process) | `docs/doc-change-log.md` | **UPDATE** — fix stale “23 cases”; add PR #5 → PR #6 entry |
| (factory artifact) | `docs/ckf-pr6-namespace-import-hint-review.md` | **ADD** — this review package |

**Official User Guide (`doc/userguide/`):** **NOTE** — optional later upstream PR; living `docs/` is enough for ACME onboarding this cycle.

---

## Proposed living-doc updates (plain language)

1. **Onboarding** — After Jordan’s code change, tell the next engineer: study the worked example, fill the readiness gate (PR #5 story), then run `/update-docs` so Maya Chen gets a **separate** docs PR (this one).
2. **Change log** — Correct the old “23 testdata cases” line; record Trigger **PR #5** → Doc **PR #6**.
3. **Architecture** — Mark keyword-resolution docs reviewed 2026-07-14 after the import-hint ship.
4. **This package** — Leave an auditable CKF artifact in `docs/` so demos and auditors see *why* PR #6 exists.

---

## Who must review before this ships

| Role | Person | Why |
|------|--------|-----|
| **Phase 1 documentation owner** | **Maya Chen** | Required on every living-doc PR — no auto-merge (`.cursor/rules/living-knowledge.mdc`) |
| Code maintainer | (already on PR #5 / `namespace.py`) | Behavior already gated by atest; docs must not invent different message text |
| QA (consult) | Suite owner for keyword messaging | Confirm docs still say **53 passed** and additive-suffix blast-radius rule |
| DevOps (consult) | CI path filters | Doc PR should run `acme-onboarding-validation.yml` (`docs/**`) |

**Merge rule:** Maya Chen approves → merge PR #6. Do **not** bundle silent doc rewrites into the code PR.

---

## Documentation update summary (PR-ready)

### Trigger
- Branch (proposed): `docs/ckf-pr6-namespace-import-hint`
- Code PR / trigger: **#5** + `src/robot/running/namespace.py`
- Changed code paths:
  - `src/robot/running/namespace.py`
  - `atest/testdata/keywords/keyword_recommendations.robot` (and related no-recommendation expectations)
  - `atest/robot/keywords/keyword_recommendations.robot`

### Impact analysis
| Changed file | Impacted docs | Action |
|--------------|---------------|--------|
| `namespace.py` | `architecture.md` | UPDATE (reviewed date + cross-link) |
| `namespace.py` | `module-guide.md` | SKIP rewrite — snippet current |
| `namespace.py` | `testing-guide.md` | SKIP rewrite — examples current |
| `namespace.py` | `onboarding.md` | UPDATE — CKF handoff |
| atest keyword recommendations | `testing-guide.md` | VERIFY |
| factory | `doc-change-log.md` | UPDATE |
| factory | `ckf-pr6-namespace-import-hint-review.md` | ADD |

### Changes (plain language)
- Jordan’s `namespace.py` import-hint made “error ends at the base sentence” knowledge stale.
- PR #6 is the Continuous Knowledge Factory closing that loop for ACME onboarding docs.
- Maya Chen is the required human reviewer before docs ship.

### Files modified (when approved)
- `docs/ckf-pr6-namespace-import-hint-review.md` (this artifact)
- `docs/onboarding.md`
- `docs/architecture.md`
- `docs/doc-change-log.md`

### Reviewer
**Maya Chen** (Phase 1 human reviewer)

### Human approval
**Required:** Yes — do not commit or merge without Maya Chen’s approval

### Checklist
- [x] Onboarding examples updated (CKF handoff drafted)
- [x] Test commands verified against repo (`53 passed` / import-hint text)
- [x] No content duplicated from `doc/userguide/`
- [x] `doc-change-log.md` entry drafted
- [ ] **Human approval received (Maya Chen)**

---

## Verification Jordan already ran

```bash
python atest/run.py atest/robot/keywords/keyword_recommendations.robot
# 53 tests, 53 passed
```

Message under test (no-recommendation path):

```text
No keyword with name '<name>' found. Verify the keyword name and that required libraries or resource files are imported.
```

---

## Ask

**Maya Chen — approve these Continuous Knowledge Factory doc updates so we can open / merge PR #6?**

Related: [PR #5](https://github.com/zestysarah/RobotFramework-Guide/pull/5) · `/update-docs` · `@living-knowledge` · `docs/pr-readiness-template.md`
