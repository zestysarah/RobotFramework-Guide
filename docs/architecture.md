# Robot Framework — Architecture

**Audience:** Engineers making their first code change.

**Complements:** [`doc/userguide/`](../doc/userguide/) (user-facing) and [`doc/api/`](../doc/api/) (Sphinx API reference).

**Owner:** Maya Chen (Phase 1 reviewer) · **Last reviewed:** 2026-07-14  
*(Re-reviewed after Jordan Lee’s `namespace.py` import-hint ship — Continuous Knowledge Factory beat on PR #5.)*

---

## What this repository is

Robot Framework **core** — the framework that parses `.robot` files, executes keywords, and produces log/report output. This is not a consumer test project.

---

## Execution pipeline

```mermaid
flowchart LR
    A[".robot / .resource files"] --> B["robot.parsing"]
    B --> C["robot.running"]
    C --> D["robot.output"]
    D --> E["robot.result"]
    E --> F["robot.reporting"]
    F --> G["log.html, report.html, output.xml"]
```

| Phase | Package | Key entry types |
|-------|---------|-----------------|
| CLI | `src/robot/run.py`, `rebot.py`, `libdoc.py` | `Application`, `run()`, `run_cli()` |
| Parsing | `robot.parsing` | Lexer, tokenizer, AST (`parsing/model/`) |
| Running | `robot.running` | `TestSuiteBuilder`, `Namespace`, keyword runners |
| Variables | `robot.variables` | Scoping, replacement, evaluation |
| Model | `robot.model` | Shared suite/test/keyword objects |
| Output | `robot.output` | Loggers, listeners, `output.xml` |
| Result | `robot.result` | Post-execution model, merging (rebot) |
| Reporting | `robot.reporting` | HTML log/report generation |
| Libraries | `robot.libraries` | BuiltIn, String, Collections, … |
| Libdoc | `robot.libdocpkg/`, `src/web/` | Library documentation tool + web UI |

---

## Stable vs internal APIs

| Surface | Location | Stability |
|---------|----------|-----------|
| **Public API** | `robot.api` | Stable — treat changes as breaking |
| **`run()` / `run_cli()`** | `robot.run`, `robot.rebot` | Stable |
| **Standard library keywords** | `robot.libraries.*` | Stable keyword signatures |
| **Everything else under `src/robot/`** | Internal | Can change between releases |

When in doubt, check [`doc/api/autodoc/`](../doc/api/autodoc/) and keyword docstrings.

---

## Keyword resolution (running phase)

Unsupported keywords are resolved at **runtime**, not parse time:

```
Test step → Namespace.get_runner(name)
         → KeywordStore._get_runner(name)
         → no match → _raise_no_keyword_found()
         → KeywordRecommendationFinder (optional "Did you mean:")
         → if no similar keywords: append import-hint suffix to base message
         → KeywordError → test FAIL
```

**Key files:**
- `src/robot/running/namespace.py` — lookup and error messages
- `src/robot/utils/recommendations.py` — fuzzy match formatting
- `src/robot/running/invalidkeyword.py` — execution-time surfacing
- `src/robot/errors.py` — `KeywordError` vs `DataError`

**Demo reference:** See [onboarding worked example](onboarding.md#worked-example-keyword-not-found-messaging).  
**Knowledge Factory follow-up:** [CKF package (PR #5 · Part 2)](ckf-pr6-namespace-import-hint-review.md) — triggered after Jordan’s first contribution / `namespace.py`.

---

## Development execution path

During development, prefer running from source:

```bash
python src/robot/run.py --version
./rundevel.py atest/testdata/path/to/tests.robot   # PYTHONPATH=src, output in tmp/
```

`run.py` wires: `RobotSettings` → `TestSuiteBuilder` → execution → `ResultWriter`.

---

## Web / Libdoc

| Component | Path |
|-----------|------|
| Python libdoc | `src/robot/libdoc.py`, `libdocpkg/` |
| TypeScript UI | `src/web/libdoc/` |
| Static HTML assets | `src/robot/htmldata/` |

---

## When architecture docs must update

Run `/update-docs` after changes to:
- CLI entry points or settings (`run.py`, `conf/settings.py`)
- Execution pipeline boundaries (parsing ↔ running ↔ output)
- Public API modules (`robot.api`)
- New top-level packages under `src/robot/`

See [doc-change-log.md](doc-change-log.md) for history.

---

## Related

- [Module guide](module-guide.md) — per-package detail
- [Testing guide](testing-guide.md) — how we verify architecture behavior
- [Onboarding](onboarding.md)
