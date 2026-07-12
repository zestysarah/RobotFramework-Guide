# Robot Framework — Testing Guide

**Purpose:** How this repo verifies changes. Required reading before any behavior change.

**Owner:** Maya Chen (Phase 1 reviewer)

**Extends:** [`CONTRIBUTING.rst`](../CONTRIBUTING.rst) testing sections.

---

## Three test layers

| Layer | Location | Runner | When to use |
|-------|----------|--------|-------------|
| **Unit** | `utest/` | `python utest/run.py` | Pure Python logic, fast feedback |
| **Acceptance** | `atest/testdata/` + `atest/robot/` | `python atest/run.py` | End-to-end framework behavior |
| **Web** | `src/web/` | `npm test` | Libdoc TypeScript UI |

PRs touching `src/` should pass unit + relevant acceptance tests locally when possible.

---

## Unit tests (`utest/`)

- Framework: Python `unittest`
- Naming: `test_*.py`
- Layout mirrors `src/robot/` (`utest/running/`, `utest/parsing/`, …)

```bash
pip install -r utest/requirements.txt
python utest/run.py              # all
python utest/run.py -v running   # one area
python utest/run.py -v utils     # e.g. after recommendations.py change
```

**Example:** `utest/running/test_namespace.py` covers namespace/keyword store logic.

---

## Acceptance tests — the two-layer pattern

This is the most distinctive testing convention in the repo.

### Layer 1: `atest/testdata/`

Minimal `.robot` files exercising **one behavior**. Expected outcome is often in test `[Documentation]`:

```robotframework
Implicit Long Alphanumeric Garbage Keyword
    [Documentation]    FAIL
    ...    No keyword with name '…' found. Verify the keyword name and that required libraries or resource files are imported.
    xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
```

### Layer 2: `atest/robot/`

Meta-tests that **run** testdata and assert outcomes:

```robotframework
*** Settings ***
Suite Setup      Run Tests    ${EMPTY}    keywords/keyword_recommendations.robot
Resource         atest_resource.robot

*** Test Cases ***
Implicit Long Alphanumeric Garbage Keyword
    Check Test Case    ${TESTNAME}
```

Shared keywords live in `atest/resources/atest_resource.robot`:
- `Run Tests` — executes framework CLI against testdata
- `Check Test Case` — validates pass/fail and message against Documentation

**Rule:** Behavior changes need **both** testdata update and robot runner case (if new scenario).

---

## Worked example: keyword recommendations

| File | Role |
|------|------|
| `atest/testdata/keywords/keyword_recommendations.robot` | Defines scenarios + exact expected FAIL text |
| `atest/robot/keywords/keyword_recommendations.robot` | Runs and verifies each test by name |
| `src/robot/running/namespace.py` | Implementation under test |

```bash
python atest/run.py atest/robot/keywords/keyword_recommendations.robot
# Demo result: 53 tests, 53 passed
```

**Warning:** 100+ tests assert exact `"No keyword with name '…' found."` substrings. Message changes have large blast radius — prefer additive suffixes. The import-hint suffix applies to all no-recommendation cases across `atest/testdata/` (~130 expectations); "Did you mean" and "Did you try using keyword" cases keep their existing expected text.

---

## Web tests (`src/web/`)

```bash
cd src/web && npm install && npm test
```

CI: `.github/workflows/web_tests.yml` — triggers on `src/web/` changes.

---

## CI workflows (PR gates)

| Workflow | Path filters | Matrix |
|----------|--------------|--------|
| `unit_tests_pr.yml` | `src/**`, `utest/**` | Python 3.8 & 3.13, Ubuntu & Windows |
| `acceptance_tests_cpython_pr.yml` | `src/**`, `atest/**` | Same |
| `acme-onboarding-validation.yml` | `docs/**`, `.cursor/**`, worked-example paths | Ubuntu, Python 3.13 |
| `web_tests.yml` | `src/web/**` | Node 16, Jest |

Acceptance CI uses `--exclude no-ci` (skips manual/telnet tests).

---

## Pre-PR test commands by change type

| Changed | Minimum local verification |
|---------|---------------------------|
| `src/robot/utils/recommendations.py` | `python utest/run.py -v utils` + targeted atest |
| `src/robot/running/namespace.py` | `python atest/run.py atest/robot/keywords/keyword_recommendations.robot` |
| `src/robot/parsing/` | `python utest/run.py -v parsing` + `atest/robot/parsing/...` |
| `src/robot/libraries/BuiltIn.py` | `utest/` + `atest/robot/standard_libraries/builtin/...` |
| `src/web/` | `npm test` |
| Docs only (`docs/`) | No code tests; Maya Chen reviews accuracy |

Always run `invoke format` on touched Python before push.

---

## Adding a new acceptance test (checklist)

1. Create minimal scenario in `atest/testdata/<area>/your_feature.robot`
2. Put expected `PASS` or `FAIL` (+ message) in `[Documentation]`
3. Add runner case in `atest/robot/<area>/your_feature.robot` using `Check Test Case`
4. Run targeted: `python atest/run.py atest/robot/<area>/your_feature.robot`
5. Update this guide if you introduce a **new pattern** (not for every test)

---

## Related

- [Onboarding](onboarding.md)
- [Module guide](module-guide.md)
- [Documentation change log](doc-change-log.md)
