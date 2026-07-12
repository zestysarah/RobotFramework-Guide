# Robot Framework — Module Guide

**Purpose:** Answer "where do I edit?" for common contribution types.

**Owner:** documentation owner (demo role)

---

## Quick lookup

| I want to… | Primary location | Also check |
|------------|------------------|------------|
| Fix runtime keyword behavior | `src/robot/running/` | `utest/running/`, `atest/robot/keywords/` |
| Change error messages | `src/robot/running/namespace.py`, `src/robot/utils/` | Exact-message atest in `atest/testdata/` |
| Add/fix parser behavior | `src/robot/parsing/` | `utest/parsing/`, `atest/robot/parsing/` |
| Add standard library keyword | `src/robot/libraries/<Lib>.py` | `invoke library-docs <Lib>`, atest under `atest/robot/standard_libraries/` |
| Change variable handling | `src/robot/variables/` | `utest/variables/`, `atest/robot/variables/` |
| Change log/report output | `src/robot/output/`, `result/`, `reporting/` | `utest/output/`, `utest/reporting/` |
| Change Libdoc | `libdocpkg/`, `src/web/libdoc/` | `utest/libdoc/`, `npm test` in `src/web/` |
| Expose stable API | `src/robot/api/` | `utest/api/`, `doc/api/` — **extra review** |

---

## `src/robot/running/` — execution engine

| Submodule | Responsibility |
|-----------|------------------|
| `builder/` | Build executable suite from parsed model |
| `namespace.py` | Keyword lookup, libraries, resources, recommendations |
| `arguments/` | Argument spec, conversion, validation |
| `bodyrunner.py` | Run keywords, control structures |
| `timeouts/` | Keyword/suite timeouts |
| `importer.py` | Library/resource import |

**Example change:** `_raise_no_keyword_found()` in `namespace.py` (lines ~301–326) — raises with "Did you mean" when fuzzy matches exist; otherwise appends an import-hint suffix:

```python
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

**Tests:** `utest/running/test_namespace.py`, `atest/robot/keywords/keyword_recommendations.robot`

---

## `src/robot/parsing/`

| Submodule | Responsibility |
|-----------|----------------|
| `lexer/` | Tokenize `.robot`, `.resource`, Markdown suites |
| `parser/` | Build AST |
| `model/` | Statement and structure objects |

**Convention:** Parsing errors use `DataError(syntax=True)` — different from runtime `KeywordError`.

---

## `src/robot/libraries/` — standard libraries

- One module per library (`BuiltIn.py`, `String.py`, …)
- Keywords are methods with Robot Framework docstring format
- Mark new keywords: `New in Robot Framework X.Y.`

Regenerate library docs after docstring changes:

```bash
invoke library-docs BuiltIn
```

---

## `src/robot/variables/`

Variable assignment, scoping, files, evaluation. Mirror structure in `utest/variables/` and `atest/robot/variables/`.

---

## `src/robot/utils/`

Shared internals: `recommendations.py`, `normalizing.py`, `robottypes.py`, etc.

**Note:** Changes here may have wide blast radius — search usages with `rg` before editing.

---

## `src/robot/api/` — public surface

Modules like `robot.api.deco`, `robot.api.interfaces`, `robot.api.parsing`.

**Rule:** Any signature or behavior change needs release notes and compatibility review.

---

## `src/web/` — Libdoc frontend

- TypeScript + Parcel + Jest
- `cd src/web && npm install && npm test`
- CI: `.github/workflows/web_tests.yml` (paths: `src/web/`)

---

## Supporting directories (not `src/robot/`)

| Path | Role |
|------|------|
| `atest/testdata/` | Minimal fixtures — expected pass/fail in `[Documentation]` |
| `atest/robot/` | Meta-tests using `Run Tests` / `Check Test Case` |
| `atest/resources/atest_resource.robot` | Shared runner keywords |
| `utest/` | Python `unittest`, mirrors `src/robot/` layout |
| `doc/userguide/` | Official User Guide (reST) — separate from this `docs/` folder |
| `tasks.py` | Invoke tasks (`format`, `library-docs`, release) |

---

## Module doc update triggers

| Change in | Update section |
|-----------|----------------|
| New subpackage under `running/` | `running/` table |
| New standard library | Quick lookup + `libraries/` |
| Moved/renamed module | Affected submodule table |
| New test location pattern | Supporting directories |

Use `/update-docs` — do not update this file silently in code-only PRs.

---

## Related

- [Architecture](architecture.md)
- [Testing guide](testing-guide.md)
- [Onboarding](onboarding.md)
