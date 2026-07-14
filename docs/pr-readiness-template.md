# PR Readiness — Jordan Lee’s first code ship (ACME)

> **Story:** Jordan Lee is a **new ACME engineer** (Day 2–3). This is the filled gate for **first contribution that ships product code** — not a docs-only chore.  
> **Change:** When a keyword is missing and there is no “Did you mean” match, append import-hint guidance.  
> **Criteria:** [`.cursor/rules/pr-readiness.mdc`](../.cursor/rules/pr-readiness.mdc) · [`.cursor/rules/repository-conventions.mdc`](../.cursor/rules/repository-conventions.mdc) · [`docs/onboarding.md`](onboarding.md)

**GitHub:** [PR #5](https://github.com/zestysarah/RobotFramework-Guide/pull/5) (first contribution · this readiness package) → docs sync in [PR #6](https://github.com/zestysarah/RobotFramework-Guide/pull/6)  
**Code reviewers:** maintainer / pair on `src/robot/running/`  
**Docs reviewer:** Maya Chen (living docs — Continuous Knowledge Factory PR #6)

---

## SDLC map (whole lifecycle)

| Phase | What Jordan did | Artifact in this repo |
|-------|-----------------|------------------------|
| **1. Intake** | Clarify user-visible failure mode | Issue / goal below |
| **2. Discover** | Read architecture + module guide | `docs/architecture.md`, `docs/module-guide.md` |
| **3. Design** | Smallest additive suffix; leave “Did you mean” alone | Scope §3 |
| **4. Implement** | Edit runtime keyword lookup | `src/robot/running/namespace.py` → `_raise_no_keyword_found()` |
| **5. Test** | Two-layer acceptance + exact FAIL text | `atest/testdata/` + `atest/robot/` |
| **6. Quality** | Format before push | `invoke format` (`CONTRIBUTING.rst`) |
| **7. CI** | Predict path-filtered workflows | `.github/workflows/*_pr.yml` |
| **8. Docs** | Living docs + change log → Maya Chen | `docs/` + `/update-docs` |
| **9. Review** | Pass gate → human review → merge | This file §9–10 |

---

## Header

| Field | Value |
|-------|-------|
| Author | **Jordan Lee** — new ACME engineer |
| Branch | `docs/pr-readiness-template` (readiness package for first ship) |
| Linked issue | Improve keyword-not-found errors when libraries/resources were never imported |
| Date | 2026-07-14 |
| Overall status | ☑ **Pass — ready for human review** &nbsp;&nbsp; ☐ Needs Work |

---

## 1. Intake — problem & outcome (PM)

- **Goal (one sentence):** When Robot cannot find a keyword and has **no** similar-name recommendations, the FAIL message must tell the user to verify the keyword name **and** that required libraries or resource files are imported.
- **User-visible behavior change?** ☑ **Yes** &nbsp;&nbsp; ☐ No
- **Before:** `No keyword with name 'X' found.` (dead end when the real issue is a missing `Library` / `Resource`)
- **After:** same base message **plus**  
  `Verify the keyword name and that required libraries or resource files are imported.`
- **Risk level:** ☐ Low &nbsp;&nbsp; ☑ **Medium** &nbsp;&nbsp; ☐ High  
  *(Error-message improvement in `src/robot/running/` — safe first path per onboarding, but exact-message atest blast radius.)*

**Pipeline stage** (`docs/architecture.md`):  
☐ parsing &nbsp; ☑ **running** &nbsp; ☐ variables &nbsp; ☐ output &nbsp; ☐ result &nbsp; ☐ reporting &nbsp; ☐ libraries &nbsp; ☐ api &nbsp; ☐ web &nbsp; ☐ docs only

**Keyword resolution flow Jordan traced:**

```text
Test step → Namespace.get_runner(name)
         → no match → _raise_no_keyword_found()
         → KeywordRecommendationFinder ("Did you mean"?)
         → if no suggestions: append import-hint suffix → KeywordError → FAIL
```

---

## 2. Discover — conventions & similar code

Sources: `repository-conventions.mdc` · `module-guide.md` · `architecture.md`

| Check | Done |
|-------|------|
| Stayed in approved paths (`src/robot/running/`, `atest/`, then living `docs/`) | ☑ |
| Cited only real repo paths/commands | ☑ |
| Runtime error type = `KeywordError` (not parse-time `DataError`) | ☑ |
| `src/robot/api/` untouched — no public API break | ☑ |
| Followed existing recommendation pattern instead of new abstraction | ☑ |
| No drive-by refactor / unrelated format | ☑ |

**Similar example used:**  
Existing `KeywordRecommendationFinder` path in `_raise_no_keyword_found()` — extend **only** the no-recommendation branch; leave “Did you mean” / “Did you try using keyword” cases unchanged (`docs/testing-guide.md` blast-radius guidance).

---

## 3. Design — smallest safe ship

| Check | Done |
|-------|------|
| Additive suffix only (do not rewrite the base `"No keyword with name '…' found."` string) | ☑ |
| No recommendation UX changes | ☑ |
| Out-of-scope listed | ☑ |

**Files intentionally changed (product ship)**

| Path | Role |
|------|------|
| `src/robot/running/namespace.py` | Implementation — import-hint suffix when `recommended == message` |
| `atest/testdata/keywords/keyword_recommendations.robot` | Layer 1 — expected FAIL text in `[Documentation]` |
| `atest/robot/keywords/keyword_recommendations.robot` | Layer 2 — `Run Tests` / `Check Test Case` |
| Other `atest/testdata/**` cases asserting the generic message | Update ~130 no-recommendation expectations (suffix); leave recommendation cases alone |

**Living docs (follow-up / same release train — Maya Chen)**

| Path | Role |
|------|------|
| `docs/architecture.md`, `module-guide.md`, `testing-guide.md`, `onboarding.md` | Document behavior |
| `docs/doc-change-log.md` | Audit trail |
| `docs/pr-readiness-template.md` | This filled SDLC gate (first-contributor demo) |

**Explicitly out of scope**
- Parser / `DataError` changes
- Fuzzy-match algorithm in `src/robot/utils/recommendations.py`
- Official User Guide rewrite (`doc/userguide/`)
- Public `robot.api` surface
- Large refactors in `namespace.py`

**Implementation sketch (already in tree — study reference):**

```python
# src/robot/running/namespace.py — _raise_no_keyword_found()
message = f"No keyword with name '{name}' found."
# ... KeywordRecommendationFinder ...
recommended = finder.recommend_similar_keywords(name, message)
if recommended != message:
    raise KeywordError(recommended)
raise KeywordError(
    f"{message} Verify the keyword name and that required libraries or "
    f"resource files are imported."
)
```

---

## 4. Implement — code quality

| Check | Command / note | Done |
|-------|----------------|------|
| Touched Python formatted | `invoke format` (`CONTRIBUTING.rst`) | ☑ |
| No secrets / junk in commit | Source + tests + docs only | ☑ |
| Manual smoke from source | `./rundevel.py` / `python3 src/robot/run.py` against testdata | ☑ |

---

## 5. Test — QA gate (two-layer acceptance)

Source: `docs/testing-guide.md`

| Layer | Path | Status |
|-------|------|--------|
| Testdata | `atest/testdata/keywords/keyword_recommendations.robot` | ☑ Updated FAIL docs |
| Meta-test | `atest/robot/keywords/keyword_recommendations.robot` | ☑ `Check Test Case` coverage |
| Unit (optional deeper) | `utest/running/test_namespace.py` | ☑ Reviewed; acceptance is the contract for message text |

**Exact error-message strings:** ☑ **Additive only**  
*(100+ tests assert the base substring; suffix updates no-recommendation cases only.)*

**Commands Jordan ran**

```text
python atest/run.py atest/robot/keywords/keyword_recommendations.robot
# 53 tests, 53 passed

# Optional Day-0 smoke still green:
python3 src/robot/run.py --version
```

| Minimum verification (`testing-guide.md`) | Ran? |
|-------------------------------------------|------|
| `src/robot/running/namespace.py` → `python atest/run.py atest/robot/keywords/keyword_recommendations.robot` | ☑ |

---

## 6. CI / DevOps — predicted PR checks

| Workflow | Path filters | On a code ship touching `src/` + `atest/`? |
|----------|--------------|---------------------------------------------|
| `unit_tests_pr.yml` | `src/**`, `utest/**` | ☑ **Yes** |
| `acceptance_tests_cpython_pr.yml` | `src/**`, `atest/**` | ☑ **Yes** |
| `web_tests.yml` | `src/web/**` | ☐ No |
| `acme-onboarding-validation.yml` | `docs/**`, `.cursor/**`, `namespace.py`, keyword_recommendations paths | ☑ **Yes** (worked-example + docs) |

Notes: acceptance CI uses `--exclude no-ci`; matrices Python 3.8 & 3.13 × Ubuntu & Windows.

---

## 7. Documentation — knowledge factory

Impact map: `repository-conventions.mdc` / `/update-docs`

| Code path | Docs reviewed |
|-----------|---------------|
| `src/robot/running/**` | `architecture.md`, `module-guide.md`, `testing-guide.md`, `onboarding.md` |
| `atest/**` | `testing-guide.md` (53-pass command) |

**Decision**  
☑ **Docs impacted** — living docs updated; `doc-change-log.md` entry; **Maya Chen** must approve doc portions before merge  
☑ Did not silently rewrite `doc/userguide/`  
☑ No auto-merge of docs/governance

---

## 8. Risks & cross-functional impact

| Role | Impact |
|------|--------|
| **PM** | Clearer FAIL text → fewer “Robot is broken” tickets when a library was never imported. Scoped: no change to recommendation UX. |
| **QA** | Regression surface = exact-message atests; must keep recommendation cases’ expected text stable. Primary suite: 53 keyword_recommendations tests. |
| **DevOps** | Expect unit + acceptance PR workflows (+ Acme onboarding validation when docs/worked-example paths change). Longer matrix runtime than docs-only PRs. |

**Technical risks**
- Message substring drift across 100+ tests if someone rewrites the base string instead of appending.
- Contributors might “fix” recommendation cases by accident — call out in PR.

**Open questions for human review**
- Should the User Guide get a follow-up upstream note, or is living `docs/` enough for this release?
- Any additional utest assertion beyond acceptance for the suffix?

**QA risks**
- False confidence if only a subset of keyword_recommendations runs locally.

**DevOps / CI risks**
- Full acceptance matrix cost on every `src/**` push — keep the diff tiny.

---

## 9. PR readiness gate (`.cursor/rules/pr-readiness.mdc`)

| Criterion | Pass? |
|-----------|-------|
| No scope creep | ☑ |
| Conventions match this repository | ☑ |
| Tests present/updated (atest two-layer) | ☑ |
| Error messages clear and consistent | ☑ |
| Documentation impact reviewed | ☑ |
| CI expectations identified | ☑ |
| Maintainability OK; no public-API surprise | ☑ |

**Verdict:** ☑ **Pass** &nbsp;&nbsp; ☐ Needs Work

**Findings**
1. Smallest safe product change: additive suffix in `_raise_no_keyword_found()` only.
2. Acceptance contract green (53/53); CI set identified for a real `src/` + `atest/` ship.
3. Living docs routed to Maya Chen — code review can proceed in parallel.

**Recommended fixes:** — none —

---

## 10. Ready for human review / ship

| Check | Done |
|-------|------|
| Topic branch (not committing straight to `main`) — `CONTRIBUTING.rst` | ☑ |
| PR explains why + before/after for user-visible FAIL text | ☑ |
| Onboarding Pre-PR checklist completed | ☑ |
| This SDLC template filled — **Pass** | ☑ |
| Code: maintainer review | ☑ Requested |
| Docs: **Maya Chen** approval before merging living-doc commits | ☑ Requested |

### PR body Jordan used for the code ship

```markdown
## Summary
- First ACME contribution: clearer keyword-not-found errors when there is no "Did you mean" match.
- Append import-hint guidance in `namespace.py` `_raise_no_keyword_found()`.
- Update acceptance testdata/meta-tests; leave recommendation cases unchanged.
- Pipeline stage: **running**. Similar pattern: existing KeywordRecommendationFinder branch.

## Test plan
- [x] `invoke format`
- [x] `python atest/run.py atest/robot/keywords/keyword_recommendations.robot` → 53 passed
- [ ] CI: unit_tests_pr.yml + acceptance_tests_cpython_pr.yml green
- [ ] Living docs: Maya Chen review

## CI expected
- [x] unit_tests_pr.yml
- [x] acceptance_tests_cpython_pr.yml
- [ ] web_tests.yml
- [x] acme-onboarding-validation.yml (docs / worked-example paths)

## Human approval
- Code: maintainer
- Docs: Maya Chen
```

---

## Reuse — blank SDLC checklist for *your* first ship

Duplicate this file, reset ☑ → ☐, and replace Jordan’s keyword story with your change. Keep citing real paths from `docs/testing-guide.md`:

| If you change… | Minimum local command |
|----------------|----------------------|
| `namespace.py` | `python atest/run.py atest/robot/keywords/keyword_recommendations.robot` |
| `recommendations.py` | `python utest/run.py -v utils` + targeted atest |
| `parsing/` | `python utest/run.py -v parsing` + `atest/robot/parsing/...` |
| `src/web/` | `cd src/web && npm test` |
| Any Python | `invoke format` |

---

## Related

- [Onboarding](onboarding.md) — worked example  
- [Architecture](architecture.md) — keyword resolution  
- [Module guide](module-guide.md) — `namespace.py`  
- [Testing guide](testing-guide.md) — two-layer atest + CI table  
- [Documentation change log](doc-change-log.md)  
- Cursor: `/first-contribution` · `/update-docs` · `@pr-readiness`
