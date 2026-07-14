# PR Readiness Template

**Purpose:** Fill this out **before** opening a pull request. It turns `.cursor/rules/pr-readiness.mdc` into a concrete checklist a new engineer (and a live demo) can walk through in under five minutes.

**Audience:** First-time ACME contributors · reviewers · demo presenters  
**Phase 1 human reviewer (docs):** Maya Chen  
**Extends:** [`docs/onboarding.md`](onboarding.md) Pre-PR checklist · [`.cursor/rules/pr-readiness.mdc`](../.cursor/rules/pr-readiness.mdc) · [`.cursor/rules/repository-conventions.mdc`](../.cursor/rules/repository-conventions.mdc)

---

## How to use (engineer)

1. Copy this file into your PR description **or** paste the filled sections into the GitHub PR body.
2. Check every box that applies. Leave N/A explicit — do not delete sections.
3. End with **Pass** or **Needs Work**. Only open the PR on **Pass**.
4. If living docs change, open a **separate** doc PR and request **Maya Chen**.

## How to use (demo)

| Beat | Show |
|------|------|
| 1 | Open this file — “this is the gate before human review” |
| 2 | Point at worked example paths (`namespace.py` + keyword_recommendations atest) |
| 3 | Run one real command from §5 (prefer the 53-test suite) |
| 4 | Tick CI boxes in §6 against `.github/workflows/` |
| 5 | Call out Maya Chen for docs (§7) — human approval, no auto-merge |

**Worked example (already in repo — study, do not re-do):**

| Artifact | Path |
|----------|------|
| Implementation | `src/robot/running/namespace.py` → `_raise_no_keyword_found()` |
| Testdata | `atest/testdata/keywords/keyword_recommendations.robot` |
| Meta-test | `atest/robot/keywords/keyword_recommendations.robot` |
| Verify | `python atest/run.py atest/robot/keywords/keyword_recommendations.robot` → **53 passed** |

---

## Header

| Field | Value |
|-------|-------|
| Author | |
| Branch | |
| Linked issue | |
| Date | |
| Overall status | ☐ **Pass** &nbsp;&nbsp; ☐ **Needs Work** |

---

## 1. Request summary

- **Goal (one sentence):**
- **User-visible behavior change?** ☐ Yes &nbsp;&nbsp; ☐ No
- **Risk level:** ☐ Low &nbsp;&nbsp; ☐ Medium &nbsp;&nbsp; ☐ High

| Risk | Typical first tasks (`docs/onboarding.md`) |
|------|--------------------------------------------|
| Low | User Guide typo in `doc/userguide/src/`; standard library docstring in `src/robot/libraries/*.py` |
| Medium | Acceptance test for a bug; error-message improvement |
| High | Core execution in `src/robot/running/` — pair with a maintainer |

**Pipeline stage** (`docs/architecture.md`):  
☐ parsing &nbsp; ☐ running &nbsp; ☐ variables &nbsp; ☐ output &nbsp; ☐ result &nbsp; ☐ reporting &nbsp; ☐ libraries &nbsp; ☐ api &nbsp; ☐ web &nbsp; ☐ docs / tooling only

---

## 2. Repository conventions

Sources: `.cursor/rules/repository-conventions.mdc` · `docs/module-guide.md`

| Check | Done |
|-------|------|
| Change stays in approved paths (`src/robot/`, `atest/`, `utest/`, `docs/`, `.cursor/`, `CONTRIBUTING.rst`, `doc/userguide/` as scoped) | ☐ |
| Every path/command cited exists in this repository (no invented APIs) | ☐ |
| Naming matches area: `snake_case` modules; `utest/<area>/test_*.py`; `atest/testdata/` + `atest/robot/` | ☐ |
| Runtime errors → `KeywordError`; parse errors → `DataError(syntax=True)` when applicable | ☐ |
| `src/robot/api/` untouched — or explicitly flagged as breaking | ☐ |
| Followed a similar existing example (path below) | ☐ |
| Avoided anti-patterns: large refactor, drive-by format, unrelated files, new abstractions without precedent | ☐ |

**Similar example used:**  
*(e.g. `src/robot/running/namespace.py` + `atest/robot/keywords/keyword_recommendations.robot`)*

---

## 3. Smallest safe scope

| Check | Done |
|-------|------|
| Diff is the smallest change that implements the request | ☐ |
| No drive-by refactors or unrelated formatting | ☐ |
| Out-of-scope items listed and left alone | ☐ |
| Prefer additive changes (especially error-message **suffixes** — see blast-radius note in `docs/testing-guide.md`) | ☐ |

**Files intentionally changed**

| Path | Role (impl / test / docs) |
|------|---------------------------|
| | |

**Explicitly out of scope**
-

---

## 4. Tests added or updated

Source: `docs/testing-guide.md`

### Minimum verification by change type

| Changed area | Minimum local command | Ran? |
|--------------|----------------------|------|
| `src/robot/running/namespace.py` | `python atest/run.py atest/robot/keywords/keyword_recommendations.robot` | ☐ |
| `src/robot/utils/recommendations.py` | `python utest/run.py -v utils` + targeted atest | ☐ |
| `src/robot/parsing/` | `python utest/run.py -v parsing` + `atest/robot/parsing/...` | ☐ |
| `src/robot/libraries/` | `utest/` + `atest/robot/standard_libraries/...` | ☐ |
| `src/web/` | `cd src/web && npm test` | ☐ |
| Docs only (`docs/`) | No code tests; Maya Chen reviews accuracy | ☐ |
| Other: _______________ | Narrowest suite for that area | ☐ |

### Acceptance two-layer pattern (behavior changes)

| Layer | Path | Status |
|-------|------|--------|
| Testdata — `atest/testdata/<area>/` | | ☐ N/A &nbsp; ☐ Updated |
| Meta-test — `atest/robot/<area>/` (`Run Tests` / `Check Test Case`) | | ☐ N/A &nbsp; ☐ Updated |

**Exact error-message strings:**  
☐ Unchanged &nbsp; ☐ Additive only &nbsp; ☐ Changed — all asserting testdata updated  
*(Warning: 100+ tests assert `"No keyword with name '…' found."` substrings.)*

**Commands run and results**

```text
# paste pass/fail counts here
```

---

## 5. Code quality checks

| Check | Command / note | Done |
|-------|----------------|------|
| Format touched Python | `invoke format` (`CONTRIBUTING.rst`; optional `invoke format -t src`) | ☐ |
| Library docstring change | `invoke library-docs <Lib>` if applicable | ☐ |
| Smoke from source | `python3 src/robot/run.py --version` and/or `./rundevel.py atest/testdata/...` | ☐ |
| No secrets or generated junk in the commit | | ☐ |

**Demo-friendly smoke (keyword messaging path):**

```bash
python atest/run.py atest/robot/keywords/keyword_recommendations.robot
# Expect: 53 tests, 53 passed
```

---

## 6. Expected CI workflows

Source: `docs/testing-guide.md` · `.github/workflows/`

| Workflow | Path filters | On this PR? |
|----------|--------------|-------------|
| `unit_tests_pr.yml` | `src/**`, `utest/**` | ☐ Yes &nbsp; ☐ No |
| `acceptance_tests_cpython_pr.yml` | `src/**`, `atest/**` | ☐ Yes &nbsp; ☐ No |
| `web_tests.yml` | `src/web/**` | ☐ Yes &nbsp; ☐ No |
| `acme-onboarding-validation.yml` | `docs/**`, `.cursor/**`, `src/robot/running/namespace.py`, keyword_recommendations atest paths | ☐ Yes &nbsp; ☐ No |

Notes from the testing guide: acceptance CI uses `--exclude no-ci`; unit/acceptance PR matrices cover Python 3.8 & 3.13 on Ubuntu & Windows.

---

## 7. Documentation impact

Impact map: `.cursor/rules/repository-conventions.mdc` · `/update-docs`

| If you touched… | Review these living docs |
|-----------------|--------------------------|
| `src/robot/running/**` | `architecture.md`, `module-guide.md`, `testing-guide.md`, `onboarding.md` |
| `src/robot/parsing/**` | `architecture.md`, `module-guide.md` |
| `src/robot/libraries/**` | `module-guide.md`, `onboarding.md` |
| `atest/**`, `utest/**` | `testing-guide.md` |
| `.github/workflows/**` | `testing-guide.md`, `onboarding.md` |
| `.cursor/**` | `onboarding.md`, `doc-change-log.md` |

**Decision**  
☐ No living-doc update — reason: ________________________________  
☐ Docs impacted — run `/update-docs`, add `docs/doc-change-log.md` entry, **separate doc PR**, reviewer: **Maya Chen**

☐ Did not rewrite official `doc/userguide/` unless that was the scoped task  
☐ Will not auto-merge documentation or governance changes

---

## 8. Risks and open questions

| Role | What to capture |
|------|-----------------|
| **PM** | Scoped user-visible outcome? |
| **QA** | Regression surface; exact-message blast radius? |
| **DevOps** | Which CI jobs; matrix cost; `no-ci` exclusions? |

**Technical risks**
-

**Open questions for human review**
-

**QA risks**
-

**DevOps / CI risks**
-

---

## 9. PR readiness gate

Mirror of `.cursor/rules/pr-readiness.mdc` — be strict but practical.

| Criterion | Pass? |
|-----------|-------|
| No scope creep | ☐ |
| Conventions match this repository | ☐ |
| Tests present or updated (utest and/or atest two-layer) | ☐ |
| Error messages clear and consistent (if any) | ☐ |
| Documentation impact reviewed | ☐ |
| CI expectations identified | ☐ |
| Maintainability OK; no public-API surprise | ☐ |

**Verdict:** ☐ **Pass** &nbsp;&nbsp; ☐ **Needs Work**

**Findings**
1.

**Recommended fixes** *(if Needs Work)*
1.

---

## 10. Ready for human review

| Check | Done |
|-------|------|
| Topic branch (not direct commits to `main`) — `CONTRIBUTING.rst` | ☐ |
| PR links issue; explains why; before/after for user-visible changes | ☐ |
| Pre-PR checklist in `docs/onboarding.md` completed | ☐ |
| This template filled; status is **Pass** | ☐ |
| Doc PR (if any): **Maya Chen** approval required before merge | ☐ |

### Paste into GitHub PR body

```markdown
## Summary
- …
- Pipeline stage / modules: …
- Similar example followed: …

## Test plan
- [ ] `invoke format`
- [ ] `python utest/run.py -v <area>` (if applicable)
- [ ] `python atest/run.py atest/robot/<area>/...` (if applicable)
- [ ] `cd src/web && npm test` (if applicable)

## CI expected
- [ ] unit_tests_pr.yml
- [ ] acceptance_tests_cpython_pr.yml
- [ ] web_tests.yml
- [ ] acme-onboarding-validation.yml

## Human approval
- Code review: maintainer / reviewer
- Doc changes: Maya Chen (if living docs updated)
```

---

## Related

- [Onboarding](onboarding.md)
- [Testing guide](testing-guide.md)
- [Module guide](module-guide.md)
- [Architecture](architecture.md)
- [Documentation change log](doc-change-log.md)
- Cursor: `/first-contribution` · `/update-docs` · `@pr-readiness`
