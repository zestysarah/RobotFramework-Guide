# PR Readiness — filled example (first ACME contribution)

> **Demo note:** This is how a **new engineer** fills the gate before human review.  
> Copy this file, clear the answers, and reuse the same sections for your own PR.  
> Criteria come from [`.cursor/rules/pr-readiness.mdc`](../.cursor/rules/pr-readiness.mdc) and [`.cursor/rules/repository-conventions.mdc`](../.cursor/rules/repository-conventions.mdc).

**Phase 1 human reviewer (docs):** Maya Chen  
**Onboarding:** [`docs/onboarding.md`](onboarding.md)

---

## Header

| Field | Value |
|-------|-------|
| Author | Jordan Lee — new ACME engineer (Day 2–3) |
| Branch | `docs/pr-readiness-template` |
| Linked issue | First contribution — onboarding Pre-PR checklist |
| Date | 2026-07-14 |
| Overall status | ☑ **Pass** &nbsp;&nbsp; ☐ Needs Work |

---

## 1. Request summary

- **Goal (one sentence):** Add a fillable PR readiness template so first contributors can confirm conventions, tests, CI, and docs impact before asking for review.
- **User-visible behavior change?** ☐ Yes &nbsp;&nbsp; ☑ **No** (living docs / process only)
- **Risk level:** ☑ **Low** &nbsp;&nbsp; ☐ Medium &nbsp;&nbsp; ☐ High

| Why Low? | From `docs/onboarding.md` Day 2–3 safe paths — documentation / checklist, not `src/robot/running/` |
|----------|--------------------------------------------------------------------------------------------------|

**Pipeline stage** (`docs/architecture.md`):  
☐ parsing &nbsp; ☐ running &nbsp; ☐ variables &nbsp; ☐ output &nbsp; ☐ result &nbsp; ☐ reporting &nbsp; ☐ libraries &nbsp; ☐ api &nbsp; ☐ web &nbsp; ☑ **docs / tooling only**

---

## 2. Repository conventions

Sources: `.cursor/rules/repository-conventions.mdc` · `docs/module-guide.md`

| Check | Done |
|-------|------|
| Change stays in approved paths (`docs/` only for this PR) | ☑ |
| Every path/command cited exists in this repository (no invented APIs) | ☑ |
| Naming matches area — markdown under `docs/`, linked from onboarding | ☑ |
| Runtime / parse error types — N/A (no Python behavior change) | ☑ |
| `src/robot/api/` untouched | ☑ |
| Followed a similar existing example (path below) | ☑ |
| Avoided anti-patterns: large refactor, drive-by format, unrelated files | ☑ |

**Similar example used:**  
`docs/onboarding.md` Pre-PR checklist + worked-example table for keyword recommendations (`src/robot/running/namespace.py`, `atest/robot/keywords/keyword_recommendations.robot`) — studied so the template cites the same real commands.

---

## 3. Smallest safe scope

| Check | Done |
|-------|------|
| Diff is the smallest change that implements the request | ☑ |
| No drive-by refactors or unrelated formatting | ☑ |
| Out-of-scope items listed and left alone | ☑ |
| Prefer additive changes | ☑ |

**Files intentionally changed**

| Path | Role |
|------|------|
| `docs/pr-readiness-template.md` | New fillable / demo checklist (this file) |
| `docs/onboarding.md` | Link from Pre-PR checklist + Cursor setup |
| `docs/doc-change-log.md` | Audit entry for Maya Chen |

**Explicitly out of scope**
- No edits under `src/robot/`
- No `atest/` / `utest/` changes
- No `doc/userguide/` rewrite
- Not re-doing the completed keyword-not-found demo PR

---

## 4. Tests added or updated

Source: `docs/testing-guide.md`

### Minimum verification by change type

| Changed area | Minimum local command | Ran? |
|--------------|----------------------|------|
| `src/robot/running/namespace.py` | `python atest/run.py atest/robot/keywords/keyword_recommendations.robot` | ☐ N/A |
| Docs only (`docs/`) | No code tests; Maya Chen reviews accuracy | ☑ |

### Acceptance two-layer pattern (behavior changes)

| Layer | Path | Status |
|-------|------|--------|
| Testdata — `atest/testdata/<area>/` | — | ☑ **N/A** |
| Meta-test — `atest/robot/<area>/` | — | ☑ **N/A** |

**Exact error-message strings:** ☑ **Unchanged**

**Commands run and results**

```text
# Optional smoke that onboarding still documents the worked example:
python atest/run.py atest/robot/keywords/keyword_recommendations.robot
# 53 tests, 53 passed (environment check — not required by this docs PR)
```

---

## 5. Code quality checks

| Check | Command / note | Done |
|-------|----------------|------|
| Format touched Python | N/A — no Python in this PR | ☑ |
| Library docstring change | N/A | ☑ |
| Smoke from source | Optional `python3 src/robot/run.py --version` during Day 0 setup | ☑ |
| No secrets or generated junk in the commit | Docs markdown only | ☑ |

---

## 6. Expected CI workflows

Source: `docs/testing-guide.md` · `.github/workflows/`

| Workflow | Path filters | On this PR? |
|----------|--------------|-------------|
| `unit_tests_pr.yml` | `src/**`, `utest/**` | ☐ Yes &nbsp; ☑ **No** |
| `acceptance_tests_cpython_pr.yml` | `src/**`, `atest/**` | ☐ Yes &nbsp; ☑ **No** |
| `web_tests.yml` | `src/web/**` | ☐ Yes &nbsp; ☑ **No** |
| `acme-onboarding-validation.yml` | `docs/**`, `.cursor/**`, worked-example paths | ☑ **Yes** &nbsp; ☐ No |

---

## 7. Documentation impact

| If you touched… | Review these living docs |
|-----------------|--------------------------|
| `.cursor/**` / new onboarding artifact | `onboarding.md`, `doc-change-log.md` |

**Decision**  
☐ No living-doc update  
☑ **Docs impacted** — this *is* the doc PR; entry added in `docs/doc-change-log.md`; reviewer: **Maya Chen**

☑ Did not rewrite official `doc/userguide/`  
☑ Will not auto-merge — waiting on Maya Chen

---

## 8. Risks and open questions

| Role | Capture |
|------|---------|
| **PM** | Outcome: first contributors have one place to prove “ready for review” before pinging humans. |
| **QA** | No framework behavior change; optional regression smoke is the existing 53-test keyword suite. |
| **DevOps** | Only `acme-onboarding-validation.yml` should run for `docs/**`. |

**Technical risks**
- Template could drift from real CI path filters if workflows change — keep citations tied to `docs/testing-guide.md`.

**Open questions for human review (Maya Chen)**
- Is the filled “Jordan Lee” example the right default for demos, or should the blank form live in a separate file?
- Any checklist items missing for library-docstring first PRs?

**QA risks**
- None for product behavior; reviewers should still spot-check links.

**DevOps / CI risks**
- Low — docs path filter only.

---

## 9. PR readiness gate

Mirror of `.cursor/rules/pr-readiness.mdc`

| Criterion | Pass? |
|-----------|-------|
| No scope creep | ☑ |
| Conventions match this repository | ☑ |
| Tests present or updated (utest and/or atest two-layer) | ☑ N/A — docs-only |
| Error messages clear and consistent (if any) | ☑ N/A |
| Documentation impact reviewed | ☑ |
| CI expectations identified | ☑ |
| Maintainability OK; no public-API surprise | ☑ |

**Verdict:** ☑ **Pass** &nbsp;&nbsp; ☐ Needs Work

**Findings**
1. Smallest safe first PR: three `docs/` files, real commands only, Maya Chen on the critical path.
2. Ready for human review on GitHub PR #5.

**Recommended fixes** *(if Needs Work)*  
— none —

---

## 10. Ready for human review

| Check | Done |
|-------|------|
| Topic branch `docs/pr-readiness-template` (not direct commits to `main`) | ☑ |
| PR explains why; docs-only scope clear | ☑ |
| Pre-PR checklist in `docs/onboarding.md` completed | ☑ |
| This template filled; status is **Pass** | ☑ |
| Doc PR: **Maya Chen** approval required before merge | ☑ |

### What Jordan pasted into the GitHub PR body

```markdown
## Summary
- Add a PR readiness template so new ACME engineers can self-check before review.
- Link it from onboarding; log it for Maya Chen.
- Pipeline stage: docs / tooling only. Similar example: onboarding Pre-PR + keyword_recommendations paths.

## Test plan
- [x] Docs-only — no `invoke format` / utest / atest required for behavior
- [ ] Spot-check links
- [ ] Confirm acme-onboarding-validation.yml
- [ ] Maya Chen review

## CI expected
- [ ] unit_tests_pr.yml
- [ ] acceptance_tests_cpython_pr.yml
- [ ] web_tests.yml
- [x] acme-onboarding-validation.yml

## Human approval
- Doc changes: Maya Chen (required)
```

---

## Reuse: blank checklist for your next PR

When you start a **new** contribution, duplicate the sections above and reset checkboxes to ☐. Keep citing only paths from this repo:

| Area | Real command (`docs/testing-guide.md`) |
|------|----------------------------------------|
| `namespace.py` | `python atest/run.py atest/robot/keywords/keyword_recommendations.robot` |
| utils recommendations | `python utest/run.py -v utils` + targeted atest |
| parsing | `python utest/run.py -v parsing` + `atest/robot/parsing/...` |
| web | `cd src/web && npm test` |
| format | `invoke format` |

**Worked code example to study (do not re-do):** `src/robot/running/namespace.py` → `_raise_no_keyword_found()` with atest pair under `keywords/keyword_recommendations.robot` (53 passed).

---

## Related

- [Onboarding](onboarding.md)
- [Testing guide](testing-guide.md)
- [Module guide](module-guide.md)
- [Architecture](architecture.md)
- [Documentation change log](doc-change-log.md)
- Cursor: `/first-contribution` · `/update-docs` · `@pr-readiness`
