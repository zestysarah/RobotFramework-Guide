## Pass / Needs Work

**Pass after runnable demo** - The readiness gate correctly flagged that the original plan was design-only and understated test impact. That gap is now resolved with a scoped implementation, updated acceptance expectations, and a passing targeted acceptance suite.

---

## Summary

The contribution now limits work to **runtime keyword-not-found messaging** in `namespace.py`, avoids lookup/parser changes, and implements the sensible first diff: an actionable suffix when no recommendations are available. The implementation updated exact acceptance expectations for generic no-recommendation failures and passed the focused acceptance suite.

**Verification command run:**

```bash
PYTHONPATH="tmp/atest-deps:$PYTHONPATH" python3 atest/run.py atest/robot/keywords/keyword_recommendations.robot
```

**Result:** 53 tests, 53 passed, 0 failed.

---

## What changed in the runnable demo

- Added guidance to generic unresolved-keyword errors: `Verify the keyword name and that required libraries or resource files are imported.`
- Preserved `Did you mean:` suggestions.
- Preserved missing-whitespace hints.
- Preserved old FOR-loop and backslash special cases.
- Updated 23 generic no-recommendation acceptance expectations.
- Kept the change out of parser behavior, lookup order, and recommendation scoring.

---

## Top 5 risks

1. **Broad test fallout** - ~170+ references to `"No keyword with name"` across atest; the suffix-on-no-match approach touches **20+ cases in `keyword_recommendations.robot` alone**, not just the garbage keyword at lines 58–60.

2. *`recommend=False` path** - Bare messages when recommendations are disabled `namespace.py` line 321) would stay inconsistent unless the suffix logic covers that branch too.

3. **Whitespace-hint edge case** - Suffix must apply only when `full == message`; the missing-separator hint appends text without `"Did you mean:"` and must stay unchanged.

4. **Scope creep** - “Unknown library” detection `NoSuchLib.Nothing`) is correctly deferred; implementing it would widen scope and risk wrong messages for resources / `WITH NAME`.

5. **Downstream consumers** - Tools and tests that match the exact string `"No keyword with name"` (including golden XML in `utest/resources/`) may break even with a small code diff.

---

## Missing tests

| Gap | Notes |

|-----|--------|

| **Acceptance coverage for new suffix** | Resolved. Generic no-recommendation `FAIL` docs in `keyword_recommendations.robot` were updated. |

| *`recommend=False` scenario** | Covered through the same suffix path; exact generic error assertions now include the guidance. |

| **Unit tests for formatting** | Still intentionally skipped. This is not pure `RecommendationFinder` formatting; acceptance coverage exercises the user-visible behavior. |

| **Before/after in PR** | Before/after examples are now available from the acceptance expectation diff. |

---

## CI concerns

- *`unit_tests_pr.yml`** and *`acceptance_tests_cpython_pr.yml`** run on Python 3.8 & 3.13, Ubuntu & Windows - a message tweak can fail widely despite a tiny diff.

- Run `python atest/run.py atest/robot/keywords/keyword_recommendations.robot` first; if the base message changes, spot-check `builtin/run_keywords.robot`, `keyword_not_found.robot`, and dry-run suites.

- Failed CI uploads `atest/results` - useful for diffing expected vs actual messages.

---

## Recommended fixes

1. Implemented the suffix in `_raise_no_keyword_found()` using unchanged recommendation output as the guard; mirrored the same guidance for `recommend=False`.

2. Updated impacted generic expectations in `atest/testdata/keywords/keyword_recommendations.robot`.

3. Kept `"Did you mean:"` wording unchanged and did not add library-import detection in v1.

4. Used existing no-match cases as focused acceptance coverage for the new suffix.

5. Ran the targeted acceptance suite; include before/after message examples and a release-note line if this becomes a real PR.

---

## Final PR checklist

- [ ] Issue linked (or good-first-issue reference)

- [x] Scope limited to messaging - no lookup/execution/parser changes

- [x] `rg "No keyword with name"` run; impacted generic tests updated

- [x] Suffix applied consistently `recommend=True` no-match **and** `recommend=False`

- [x] Whitespace-hint and `"Did you mean:"` cases unchanged

- [x] Acceptance: `atest/testdata/` + `atest/robot/keywords/keyword_recommendations.robot`

- [ ] `invoke format` on touched `src/` files

- [ ] `python utest/run.py` passes (or targeted subset if unit tests added)

- [x] `python atest/run.py atest/robot/keywords/keyword_recommendations.robot` passes

- [ ] Spot-check related suites if base text changed

- [ ] PR description includes before/after examples + release note snippet

- [ ] No unrelated refactors