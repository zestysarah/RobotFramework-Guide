# Improve unsupported keyword validation messaging

## Summary

In Robot Framework, an “unsupported keyword” is handled at **runtime**, not during parsing. When a test step names a keyword that cannot be resolved, `KeywordStore._raise_no_keyword_found()` in `namespace.py` raises a `KeywordError`. That message may include **“Did you mean:”** suggestions (via `KeywordRecommendationFinder`) or a **missing whitespace** hint (via `RecommendationFinder`).

This is a **message-only** change: improve wording and actionable guidance without changing keyword lookup, execution, or parser behavior. The existing acceptance suite already locks in most message formats - expect many assertion updates if you change base text.

---

## 1. Relevant architecture

Unsupported keywords are resolved during the **running** phase, after parsing has already accepted the syntax.

```

Test step in .robot file

        ↓

running.builder  → builds executable suite

        ↓

Namespace.get_runner(name)

        ↓

KeywordStore.get_runner(name)

        ↓

  *get*runner() tries, in order:

    BDD prefix strip → suite file → explicit ([Lib.Kw](http://Lib.Kw)) → implicit (libraries/resources)

        ↓

  If no match → *raise*no_keyword_found()

        ↓

  KeywordRecommendationFinder.recommend_similar_keywords()

        ↓

  KeywordError raised

        ↓

[InvalidKeywordRunner.run](http://InvalidKeywordRunner.run)() → DataError(kw.error) → FAIL in log/report

```

**Key types:**

| Class | Role |

|-------|------|

| `KeywordError` | User-facing “keyword problem” exception `errors.py`) |

| `InvalidKeyword` | Placeholder when lookup fails; carries the error string `invalidkeyword.py`) |

| `KeywordRecommendationFinder` | Builds enriched message with suggestions `namespace.py`) |

| `RecommendationFinder` | Fuzzy match + formatting `utils/recommendations.py`) |

**Not in scope for this issue:** parsing/lexer errors (invalid tables, bad syntax) - those use `DataError(syntax=True)` from `robot.parsing`, a different path.

---

## 2. Files to inspect

Read these in order:

| Priority | File | Why |

|----------|------|-----|

| 1 | `src/robot/running/namespace.py` | `_raise_no_keyword_found()`, `_raise_multiple_keywords_found()`, `KeywordRecommendationFinder` |

| 2 | `src/robot/utils/recommendations.py` | `"Did you mean:"` formatting, missing-argument-separator hint |

| 3 | `src/robot/running/invalidkeyword.py` | How the error is surfaced at execution time |

| 4 | `src/robot/errors.py` | `KeywordError` vs `DataError` semantics |

| 5 | `src/robot/running/namespace.py` `get_runner`) | `recommend_on_failure` flag - performance-sensitive (#4659, #5051) |

| 6 | `atest/testdata/keywords/keyword_recommendations.robot` | Canonical message expectations |

| 7 | `atest/robot/keywords/keyword_recommendations.robot` | Acceptance runner for recommendations |

| 8 | `demo-artifacts/first-pr-plan.md`, `pr-readiness-review.md` | Scoped expectations for this exercise |

**Search before editing:**

```bash

rg "No keyword with name" atest/ utest/

rg "_raise_no_keyword_found|recommend_similar" src/

```

There are **100+** acceptance tests asserting exact `"No keyword with name '…' found."` text.

---

## 3. Similar examples in the repository

### A. Base “not found” message

```301:321:src/robot/running/[namespace.py](http://namespace.py)

    def *raise*no_keyword_found(self, name, recommend=True):

        if name.strip(": ").upper() == "FOR":

            raise KeywordError(

                f"Support for the old FOR loop syntax has been removed. "

                f"Replace '{name}' with 'FOR', end the loop with 'END', and "

                f"remove escaping backslashes."

            )

        if name == "\\":

            raise KeywordError(

                "No keyword with name '\\' found. If it is used inside a for "

                "loop, remove escaping backslashes and end the loop with 'END'."

            )

        message = f"No keyword with name '{name}' found."

        if recommend:

            finder = KeywordRecommendationFinder(

                self.suite_file,

                *self.libraries.values(),

                *self.resources.values(),

            )

            raise KeywordError(finder.recommend_similar_keywords(name, message))

        raise KeywordError(message)

```

**Pattern:** special cases get **context-specific guidance**; generic case gets a short base message + optional recommendations.

### B. “Did you mean” formatting

```62:76:src/robot/utils/[recommendations.py](http://recommendations.py)

    def format(self, message: str, recommendations: "Sequence[str]") -> str:

        """Add recommendations to the given message.

        The recommendation string looks like::

            <message> Did you mean:

                <recommendations[0]>

                <recommendations[1]>

                <recommendations[2]>

        """

        if recommendations:

            message += " Did you mean:"

            for rec in recommendations:

                message += f"\n    {rec}"

        return message

```

### C. Missing whitespace between keyword and args

```302:315:atest/testdata/keywords/keyword_recommendations.robot

Missing separator between keyword and arguments

    [Documentation]    FAIL

    ...    No keyword with name 'Should Be Equal ${variable} 42' found. \

    ...    Did you try using keyword 'BuiltIn.Should Be Equal' and \

    ...    forgot to use enough whitespace between keyword and arguments?

    Should Be Equal ${variable} 42

```

### D. Multiple matches (related error path)

```537:545:src/robot/running/[namespace.py](http://namespace.py)

    def *raise*multiple_keywords_found(self, keywords, name, implicit=True):

        if any(kw.embedded for kw in keywords):

            error = f"Multiple keywords matching name '{name}' found"

        else:

            error = f"Multiple keywords with name '{name}' found"

            if implicit:

                error += ". Give the full name of the keyword you want to use"

        names = sorted(kw.full_name for kw in keywords)

        raise KeywordError("\n    ".join([error + ":", *names]))

```

### E. Acceptance test pattern

`atest/testdata/…` defines behavior; `atest/robot/…` verifies via `Check Test Case`. See `keyword_recommendations.robot` on both sides.

---

## 4. Small implementation plan

**Scope:** messaging only. Do not change lookup order, recommendation cutoff, or when recommendations run.

### Step 1 - Reproduce and baseline

```bash

pip install -r requirements-dev.txt

pip install -r utest/requirements.txt

# Create a minimal repro under atest/testdata first

./[rundevel.py](http://rundevel.py) atest/testdata/keywords/keyword_recommendations.robot

```

Note current messages for:

- unknown keyword (no suggestions)

- misspelled keyword (with “Did you mean:”)

- wrong library prefix `NoSuchLib.Nothing`)

- missing whitespace case

### Step 2 - Decide what “clearer” means (pick 1–2 improvements)

Examples that fit existing patterns:

| Scenario | Current | Possible improvement |

|----------|---------|----------------------|

| No match, no suggestions | `No keyword with name 'X' found.` | Append: `Check that the keyword exists and libraries/resources are imported.` |

| Explicit `Lib.Kw`, library missing | `No keyword with name 'NoSuchLib.Nothing' found.` | Detect unknown owner: `No library 'NoSuchLib' imported.` (only if cheap to detect - see risks) |

| Generic miss | same base message | Keep base text; improve recommendation intro only |

**Safest first change:** extend the base message in `_raise_no_keyword_found()` only when `recommend=False` or when recommendations return unchanged - avoids rewriting 50+ “Did you mean” tests.

### Step 3 - Implement (smallest diff)

Likely touch points:

1. *`namespace.py`** - adjust `message = f"No keyword with name '{name}' found."` and/or add a helper `_format_keyword_not_found(name, suffix="")`.

2. *`recommendations.py`** - only if changing recommendation wording (e.g. “Did you mean” → “Similar keywords:”).

3. **Do not touch** `invalidkeyword.py` unless the surfacing path changes (it shouldn’t).

Run formatter:

```bash

invoke format -t src/robot/running/[namespace.py](http://namespace.py) src/robot/utils/[recommendations.py](http://recommendations.py)

```

### Step 4 - Update tests surgically

- Add **one new** test case in `atest/testdata/keywords/keyword_recommendations.robot` (or a new small file) for the new wording.

- Add matching case in `atest/robot/keywords/keyword_recommendations.robot`.

- Update any tests whose exact `FAIL` documentation no longer matches - search with `rg`.

Optional unit test in `utest/utils/test_recommendations.py` (new file) for pure string formatting - no unit tests exist for `RecommendationFinder` today.

---

## 5. Test plan

### Unit tests

| Test | Assert |

|------|--------|

| `RecommendationFinder.format()` | Base message + recommendations unchanged unless intentionally changed |

| `find_and_format()` with no candidates | Returns base message (+ new suffix if added) |

| `_check_missing_argument_separator()` | Whitespace hint still appended correctly |

Run:

```bash

python utest/[run.py](http://run.py) -v utils    # after adding test_[recommendations.py](http://recommendations.py)

```

### Acceptance tests

| Scenario | Location |

|----------|----------|

| Misspelled keyword + suggestions | existing `keyword_recommendations.robot` |

| Garbage keyword (no suggestions) | same file |

| Missing whitespace | same file |

| **New:** improved generic message | new/updated test case with exact `FAIL` in `[Documentation]` |

Run targeted:

```bash

pip install -r atest/requirements-run.txt

python atest/[run.py](http://run.py) atest/robot/keywords/keyword_recommendations.robot

```

If base message text changes globally:

```bash

rg -l "No keyword with name" atest/testdata | head

python atest/[run.py](http://run.py) atest/robot/standard_libraries/builtin/run_keywords.robot  # spot-check

```

### Manual smoke

```bash

./[rundevel.py](http://rundevel.py) --name repro path/to/minimal.robot

```

Confirm log shows improved message; valid keywords still pass.

---

## 6. Risks

| Risk | Mitigation |

|------|------------|

| **Breaking 100+ exact message assertions** | Search `rg "No keyword with name"` before editing; prefer additive suffix over rewriting base text |

| **Performance regression** | Don’t enable heavier recommendation logic by default; `recommend_on_failure` is already a hot path |

| **Changing `KeywordError` semantics** | Don’t reclassify as `DataError` - breaks `Run Keyword And Expect Error` behavior |

| **Library-not-imported detection** | Splitting `Lib.Kw` into library vs keyword errors needs careful handling of resources, `WITH NAME`, search order - easy to get wrong; defer unless issue requires it |

| **Translation / tooling** | External tools may parse `"No keyword with name"` literally - note in PR if message format changes |

| **Scope creep into parser** | “Invalid test syntax” is a separate code path; keep PR focused |

---

## 7. PM impact

- **User value:** Faster debugging for test authors and new framework contributors; fewer “what went wrong?” support questions.

- **Acceptance criteria** (from `demo-artifacts/release-impact.md`):

  - Error clearly identifies a missing/unresolved keyword

  - Message suggests a next step (import library, fix typo, add whitespace)

  - Valid tests still pass

- **Release notes:** One line under “Fixes/enhancements” if message text changes in a user-visible way.

- **No roadmap/blocker impact** - small UX improvement, no API or schema change.

---

## 8. QA impact

**Test scenarios to verify:**

| # | Scenario | Expected |

|---|----------|----------|

| 1 | Unknown keyword | New/improved message |

| 2 | Misspelled keyword | Suggestions still appear |

| 3 | Wrong library name `Lib.Kw`) | Sensible message (existing or improved) |

| 4 | Missing whitespace before args | Whitespace hint preserved |

| 5 | Multiple matching keywords | Unchanged multi-match message |

| 6 | Valid keyword execution | Still PASS |

| 7 | `Run Keyword And Ignore Error` | Error string matches new format |

| 8 | Old FOR / `\` in loop | Special messages unchanged |

**Regression:** Run full `keyword_recommendations` suite + spot-check `builtin/run_keywords.robot`, `running/for/for.robot`.

---

## 9. DevOps impact

- **No** infrastructure, dependency, or pipeline changes.

- **CI:** PRs touching `src/` trigger:

  - `unit_tests_pr.yml` (Python 3.8 & 3.13, Ubuntu & Windows)

  - `acceptance_tests_cpython_pr.yml` (same matrix, `--exclude no-ci`)

- **Risk:** Message changes can fail CI broadly even with a small code diff - run targeted atest locally before push.

- **Artifacts:** Failed atest uploads `atest/results` in CI - use for diffing expected vs actual messages.

---

## 10. PR checklist

- [ ] Issue linked (or `good first issue` referenced)

- [ ] Scope limited to validation **messaging** - no lookup/execution changes

- [ ] Inspected `namespace.py`, `recommendations.py`, `invalidkeyword.py`

- [ ] Searched `rg "No keyword with name"` for impacted tests

- [ ] New/updated acceptance test in `atest/testdata/` + runner in `atest/robot/`

- [ ] Optional unit test for pure formatting logic

- [ ] `invoke format` run on touched Python files

- [ ] `python utest/run.py` (or targeted subset) passes

- [ ] `python atest/run.py atest/robot/keywords/keyword_recommendations.robot` passes

- [ ] Spot-check related suites if base message changed

- [ ] PR description includes **before/after message examples**

- [ ] Release note snippet if user-visible wording changed

- [ ] No unrelated refactors

---

## Suggested first change (concrete)

If you want the smallest safe PR, add an **actionable suffix only when no recommendations are found**:

```python

# [namespace.py](http://namespace.py) - conceptual, not committed

message = f"No keyword with name '{name}' found."

full = finder.recommend_similar_keywords(name, message)

if full == message:

    full += " Verify the keyword name and that required libraries or resource files are imported."

raise KeywordError(full)

```

Then add **one** acceptance test for a garbage keyword (already exists at line 58–60 of `keyword_recommendations.robot`) - update its expected `FAIL` text to include the new suffix.

That gives clearer guidance for the hardest case (no typo suggestions) while leaving all “Did you mean:” tests untouched.

---

