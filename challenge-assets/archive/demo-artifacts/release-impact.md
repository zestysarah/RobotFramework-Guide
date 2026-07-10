# Release Impact

## PM

Improves onboarding and usability by making unsupported keyword errors easier to understand and resolve.

**Acceptance criteria:**

- The error clearly identifies an unresolved keyword (not a parser/syntax problem).
- The message suggests a concrete next step (fix typo, import library/resource, add whitespace).
- Valid tests and existing keyword execution behavior are unchanged.

**Release notes:** One line under fixes/enhancements if user-visible wording changes.

## QA

Adds stronger negative-path coverage and validates improved error messaging.

**Test scenarios:**

| Scenario | Notes |
|----------|--------|
| Unknown keyword (no suggestions) | Primary target for clearer guidance |
| Misspelled keyword | "Did you mean:" must still work |
| Missing whitespace before args | Whitespace hint must be preserved |
| Valid keyword execution | Regression - must still PASS |
| Multiple matching keywords | Unchanged path - regression only |

**Out of scope:** Parser/syntax errors use `DataError(syntax=True)` from `robot.parsing` - a separate code path.

**Regression risk:** 100+ acceptance tests assert exact `"No keyword with name '…' found."` text. Prefer an additive suffix when no recommendations are found to limit blast radius.

## DevOps

No infrastructure changes required. Main focus is ensuring unit and acceptance tests continue to pass.

**CI impact:**

- `unit_tests_pr.yml` and `acceptance_tests_cpython_pr.yml` run on PRs touching `src/`.
- Message changes can fail CI broadly even with a small diff - run targeted suites locally first.
- Existing message assertions may need surgical updates; no pipeline or dependency changes expected.

**Suggested pre-PR commands:**

```bash
python utest/run.py -v utils
python atest/run.py atest/robot/keywords/keyword_recommendations.robot
```

## Engineering

Provides a safe, scoped first contribution that teaches repository conventions without modifying core execution behavior.

**Touch points (read in order):**

1. `src/robot/running/namespace.py` - `_raise_no_keyword_found()`
2. `src/robot/utils/recommendations.py` - suggestion formatting
3. `atest/testdata/keywords/keyword_recommendations.robot` - expected `FAIL` messages

**Suggested smallest change:** append actionable guidance only when no recommendations are returned, leaving all "Did you mean:" tests untouched.

**Contributor workflow:**

1. Find current validation behavior.
2. Inspect similar error messages.
3. Improve wording.
4. Add tests.
5. Run targeted validation before PR.

## Success Metrics

| Metric | How to observe |
|--------|----------------|
| Faster time to first meaningful PR | Onboarding exercise completed without scope creep |
| Lower PR rework rate | PR passes review on first or second iteration |
| Reduced senior engineer interruptions | Contributor resolves message/test updates independently |
| Improved onboarding experience | Clear before/after examples in PR description |

## PR Checklist

- [ ] Scope limited to messaging in `_raise_no_keyword_found()` (no lookup/execution changes)
- [ ] Searched `rg "No keyword with name" atest/ utest/` before editing
- [ ] New/updated acceptance test with exact `FAIL` in `[Documentation]`
- [ ] Optional unit test for formatting in `utest/utils/test_recommendations.py`
- [ ] `invoke format` on touched Python files
- [ ] Targeted utest + atest pass locally
- [ ] PR includes before/after message examples
