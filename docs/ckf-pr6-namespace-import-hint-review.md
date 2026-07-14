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
| **First contribution** | [PR #5](https://github.com/zestysarah/RobotFramework-Guide/pull/5) — readiness template + SDLC gate |
| **This doc PR** | **#6** — Continuous Knowledge Factory living-docs sync |
| **Acceptance proof** | `python atest/run.py atest/robot/keywords/keyword_recommendations.robot` → **53 passed** |

```text
Jordan’s first contribution (PR #5)
        │
        ▼
namespace.py import-hint ships
        │
        ▼
   /update-docs  ← Continuous Knowledge Factory
        │
        ▼
 Living docs impact map (repository-conventions.mdc)
        │
        ▼
 This package → Maya Chen → merge PR #6
```

> **Jordan:** “I finished my first contribution in PR #5 with the readiness template. Changing `namespace.py` would leave onboarding stale — PR #6 is the Knowledge Factory updating ACME’s docs. Maya Chen still has to approve.”

---

## What knowledge just became stale

| Stale / at-risk knowledge | Where it lived | Why it’s wrong after `namespace.py` |
|---------------------------|----------------|-------------------------------------|
| Generic FAIL ends at `No keyword with name '…' found.` | Older mental model / docs that stop at the base string | Runtime now **appends** import-hint guidance when recommendations are empty |
| “Message change = rewrite the base string” | Instinct when editing errors | Blast radius: 100+ atests assert the base substring — must stay **additive** (`docs/testing-guide.md`) |
| Change-log said **23** testdata cases | `docs/doc-change-log.md` (2026-07-09 entry) | Out of date vs testing-guide (~**130** no-recommendation expectations) |
| Worked example stopped at code/tests only | `docs/onboarding.md` | Missing **PR #5 → `/update-docs` → PR #6 → Maya Chen** handoff |
| Architecture “last reviewed” lag | `docs/architecture.md` | Must stay tied to current `_raise_no_keyword_found()` behavior |

**Still accurate (VERIFY — no rewrite needed):**
- `docs/module-guide.md` snippet for import-hint suffix
- `docs/testing-guide.md` FAIL example + 53-pass command
- `docs/architecture.md` resolution flow (import-hint branch)

---

## Impact analysis

| Changed file (code) | Impacted living docs | Action |
|---------------------|----------------------|--------|
| `src/robot/running/namespace.py` | `docs/architecture.md` | **UPDATE** — bump last-reviewed; link PR #6 package |
| `src/robot/running/namespace.py` | `docs/module-guide.md` | **VERIFY / SKIP** — snippet already matches code |
| `src/robot/running/namespace.py` | `docs/testing-guide.md` | **VERIFY / SKIP** — FAIL text + 53 passed already correct |
| `src/robot/running/namespace.py` | `docs/onboarding.md` | **UPDATE** — CKF handoff after first contribution |
| (factory process) | `docs/doc-change-log.md` | **UPDATE** — fix “23 cases”; add PR #5 → PR #6 entry |
| (factory artifact) | `docs/ckf-pr6-namespace-import-hint-review.md` | **ADD** — this review package |

**Official User Guide (`doc/userguide/`):** **NOTE** — optional later upstream PR; living `docs/` is enough this cycle.

---

## Who must review before this ships

| Role | Person | Why |
|------|--------|-----|
| **Phase 1 documentation owner** | **Maya Chen** | Required on every living-doc PR — no auto-merge |
| Code maintainer | PR #5 / `namespace.py` | Docs must not invent different message text |
| QA (consult) | Keyword messaging suite | Confirm **53 passed** + additive-suffix blast-radius rule |
| DevOps (consult) | CI path filters | Expect `acme-onboarding-validation.yml` on `docs/**` |

---

## Documentation update summary (PR-ready)

### Trigger
- Branch: `docs/ckf-continuous-knowledge-factory`
- Trigger PR: **#5** (Jordan’s first contribution)
- Doc PR: **#6** (this package)
- Code paths: `src/robot/running/namespace.py`, keyword_recommendations atest

### Changes (plain language)
- Jordan’s first contribution (PR #5) changed runtime keyword-not-found messaging.
- That made “error ends at the base sentence” knowledge stale.
- PR #6 is the Continuous Knowledge Factory closing the loop for ACME living docs.
- **Maya Chen** must approve before merge.

### Reviewer
**Maya Chen** (Phase 1 human reviewer)

### Human approval
**Required:** Yes — do not commit or merge without Maya Chen’s approval

### Checklist
- [x] Linked from first contribution (PR #5)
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

**Maya Chen — approve Continuous Knowledge Factory PR #6 so ACME living docs can ship after Jordan’s first contribution?**

Related: [PR #5](https://github.com/zestysarah/RobotFramework-Guide/pull/5) · [`pr-readiness-template.md`](pr-readiness-template.md) · `/update-docs` · `@living-knowledge`
