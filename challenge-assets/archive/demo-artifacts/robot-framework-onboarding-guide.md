# Robot Framework - Onboarding Guide

Robot Framework is a Python-based test automation framework. This repo is the **core framework** itself (not a user project that uses it). You run tests with the `robot` CLI; the framework parses `.robot` files, executes keywords, and produces log/report output.

---

## 1. Overall Architecture

Execution follows a clear pipeline:

```mermaid

flowchart LR

    A[".robot / .resource files"] --> B["parsing"]

    B --> C["running"]

    C --> D["output / result"]

    D --> E["reporting"]

    E --> F["HTML log & report, output.xml"]

```

| Layer | Package | Role |

|-------|---------|------|

| **CLI entry points** | `src/robot/run.py`, `rebot.py`, `libdoc.py` | `robot`, `rebot`, `libdoc` commands |

| **Parsing** | `robot.parsing` | Lexer, tokenizer, AST model for `.robot`, `.resource`, Markdown, etc. |

| **Running** | `robot.running` | Suite builder, namespace, keyword execution, timeouts |

| **Variables** | `robot.variables` | Scoping, replacement, evaluation |

| **Model** | `robot.model` | Shared data structures (suites, tests, keywords) |

| **Output** | `robot.output` | Logging, listeners, `output.xml` |

| **Result** | `robot.result` | Post-execution result model, merging, rebot |

| **Reporting** | `robot.reporting` | HTML log/report generation |

| **Libraries** | `robot.libraries` | BuiltIn, Collections, OperatingSystem, etc. |

| **Public API** | `robot.api` | Stable surface for external tools and libraries |

| **Web UI** | `src/web` | TypeScript/Parcel frontend for Libdoc (log/report moving here) |

| **HTML assets** | `robot.htmldata` | CSS/JS templates for log, report, libdoc |

**Important distinction:** Most of `src/robot/` is internal. Only `robot.api`, top-level functions `run`, `rebot`), and documented library APIs are considered stable.

During development, run the framework directly from source:

```bash

python src/robot/[run.py](http://run.py) --version

# or

./[rundevel.py](http://rundevel.py) atest/testdata/path/to/tests.robot

```

`rundevel.py` sets `PYTHONPATH=src`, writes output to `tmp/`, and is the fastest way to try changes against test data.

---

## 2. Most Important Folders

| Folder | Purpose |

|--------|---------|

| *`src/robot/`** | All framework Python code - where most feature work happens |

| *`src/web/`** | Libdoc web UI (TypeScript, Parcel, Jest) |

| *`atest/`** | Acceptance tests - the primary test suite (Robot tests Robot) |

| *`utest/`** | Python unit tests `unittest`) for internal logic |

| *`doc/`** | User Guide (reST), API docs (Sphinx), release notes, XML/JSON schemas |

| *`tasks.py`** | Invoke tasks: `format`, `set-version`, `library-docs`, release tooling |

| *`.github/workflows/`** | CI: unit tests, acceptance tests, web tests |

### Inside `src/robot/`

```

src/robot/

├── parsing/      # Lexer, parser, test data model

├── running/      # Execution engine, builders, arguments

├── variables/    # Variable handling

├── output/       # Logging during execution

├── result/       # Result model and post-processing

├── reporting/    # HTML generation

├── model/        # Shared suite/test/keyword objects

├── libraries/    # Standard libraries (BuiltIn, String, …)

├── libdocpkg/    # Libdoc documentation tool

├── htmldata/     # Static HTML/CSS/JS for reports

├── conf/         # Settings, languages

├── api/          # Public programmatic API

├── [run.py](http://run.py)        # `robot` command

└── [rebot.py](http://rebot.py)      # `rebot` command

```

---

## 3. Where New Contributors Typically Make Changes

| Change type | Where to edit |

|-------------|---------------|

| **Bug fix / new behavior** | `src/robot/<relevant-module>/` |

| **Standard library keyword** | `src/robot/libraries/*.py` + docstrings |

| **Acceptance test for a feature** | `atest/testdata/` (test data) + `atest/robot/` (runner) |

| **Unit test for internal logic** | `utest/<area>/test_*.py` |

| **User-facing documentation** | `doc/userguide/src/` |

| **Libdoc HTML UI** | `src/web/libdoc/` |

| **Output schema** | `doc/schema/` |

### The acceptance-test two-layer pattern

This is the most distinctive part of the repo:

- `*atest/testdata/`** - Minimal `.robot` files that exercise one feature. Expected pass/fail is often declared in test **Documentation** `FAIL`, `SKIP`, error message).

- *`atest/robot/`** - Meta-tests that run the testdata and assert outcomes via keywords like `Check Test Case` and `Run Tests`.

Example: `atest/robot/variables/variable_types.robot` runs `atest/testdata/variables/variable_types.robot` and verifies each test case by name.

New features almost always need **both** sides: testdata that demonstrates the behavior, and a robot runner that verifies it.

---

## 4. How Testing Works

Robot Framework uses **three test layers**:

### Unit tests `utest/`)

- Python `unittest`, files named `test_*.py`

- Mirror `src/robot/` structure `parsing/`, `running/`, `utils/`, etc.)

- Good for lexer/parser logic, argument conversion, model objects

```bash

pip install -r utest/requirements.txt

python utest/[run.py](http://run.py)              # all unit tests

python utest/[run.py](http://run.py) -v parsing     # one area

```

### Acceptance tests `atest/`)

- Robot Framework testing itself (“dogfooding”)

- Full end-to-end: CLI, libraries, output files, listeners

- CI runs with `--exclude no-ci` (skips manual/telnet tests)

```bash

pip install -r atest/requirements-run.txt

pip install -r atest/requirements.txt   # optional deps (lxml, PyYAML, …)

python atest/[run.py](http://run.py)                     # full suite (slow)

python atest/[run.py](http://run.py) atest/robot/variables/variable_types.robot  # targeted

```

### Web tests `src/web/`)

- Jest tests for the Libdoc TypeScript frontend

```bash

cd src/web && npm install && npm test

```

### CI (GitHub Actions)

| Workflow | Triggers on | Matrix |

|----------|-------------|--------|

| `unit_tests_pr.yml` | Changes to `src/`, `utest/` | Python 3.8 & 3.13, Ubuntu & Windows |

| `acceptance_tests_cpython_pr.yml` | Changes to `src/`, `atest/` | Same matrix |

| `web_tests.yml` | Changes to `src/web/` | Node 16, Jest |

PRs that touch `src/` should pass both unit and acceptance tests locally when possible.

---

## 5. Coding Conventions

### Python

- **PEP 8**, enforced by tooling (not by hand)

- **Format before PR:** `pip install -r requirements-dev.txt` then `invoke format`

  - Ruff (lint) → Black (format) → isort (imports)

  - Config in `pyproject.toml`

- **Copyright header** on every source file (Nokia / Robot Framework Foundation, Apache 2.0)

- **Type hints** required on public APIs; recommended elsewhere

  - Use syntax compatible with Python 3.8+ (stringified unions like `"int | float"`)

  - No `-> None` on void functions

- **Docstrings** on public APIs (PEP 257); internal code often omits them

- **Naming:** modules/functions `snake_case`, classes `PascalCase`

### Standard library keywords

- Docstrings use Robot Framework’s documentation format

- Include `New in Robot Framework X.Y.` for new/changed keywords

- Regenerate docs: `invoke library-docs BuiltIn` (or relevant library name)

### TypeScript `src/web/`)

- Prettier: `npm run pretty`

- Jest for tests

### Git / PR workflow

- Fork → topic branch → PR (not from `master` directly)

- Include tests with every fix/feature

- Look for `good first issue`]([https://github.com/robotframework/robotframework/issues?q=is%3Aissue+is%3Aopen+label%3A%22good+first+issue%22](https://github.com/robotframework/robotframework/issues?q=is%3Aissue+is%3Aopen+label%3A%22good+first+issue%22)) and `help wanted`]([https://github.com/robotframework/robotframework/issues?q=is%3Aissue+is%3Aopen+label%3A%22help+wanted%22](https://github.com/robotframework/robotframework/issues?q=is%3Aissue+is%3Aopen+label%3A%22help+wanted%22)) labels

- Full details: `CONTRIBUTING.rst`

---

## 6. A Safe First Contribution

Good first tasks avoid deep execution-engine changes. Examples:

| Task | Why it’s safe |

|------|---------------|

| Fix a typo in User Guide `doc/userguide/src/`) | Docs-only, no runtime risk |

| Improve a standard library docstring | Small, reviewable; run `invoke library-docs <Lib>` |

| Add/adjust an acceptance test reproducing a reported bug | Validates behavior without changing core logic first |

| Fix a `good first issue` labeled bug | Maintainers scoped it for newcomers |

### Suggested first-PR workflow

```bash

# 1. Clone and install dev tools

git clone [https://github.com/robotframework/robotframework.git](https://github.com/robotframework/robotframework.git)

cd robotframework

pip install -r requirements-dev.txt

pip install -r utest/requirements.txt

# 2. Make your change (e.g. doc fix or small bug fix in src/robot/utils/)

# 3. Format

invoke format

# 4. Run targeted tests

python utest/[run.py](http://run.py) -v utils          # if you touched utils

python atest/[run.py](http://run.py) atest/robot/...   # if behavior changed

# 5. Open PR with issue link, test evidence, and description of what changed

```

### Example: documentation-only PR

1. Pick an unclear section in `doc/userguide/src/`

2. Edit the `.rst` file

3. No code tests required; mention the section you clarified in the PR

### Example: small bug-fix PR

1. Find or file a GitHub issue

2. Add a failing case in `atest/testdata/` (expected `FAIL` in Documentation if it’s a bug repro)

3. Add verification in matching `atest/robot/` runner

4. Fix code in `src/robot/`

5. Run `invoke format`, `python utest/run.py`, and the targeted `atest/run.py` path

---

## Quick Reference

| Goal | Command |

|------|---------|

| Run framework from source | `python src/robot/run.py [options] tests.robot` |

| Quick manual test | `./rundevel.py atest/testdata/...` |

| All unit tests | `python utest/run.py` |

| All acceptance tests | `python atest/run.py` |

| Format code | `invoke format` |

| Libdoc web dev server | `cd src/web && npm install && npm run start` |

| Version | `python src/robot/run.py --version` (currently `7.5.dev1` in `setup.py`) |

---

## Mental Model for Day One

1. **Read** `README.rst` and skim `CONTRIBUTING.rst`

2. **Explore** `src/robot/run.py` → see how CLI wires parsing, running, and reporting

3. **Run** a small acceptance test subset to confirm your environment

4. **Pick** a `good first issue` or doc improvement

5. **Ask** on Slack `#devel` if you’re unsure whether something belongs in core vs. an external library

The project intentionally tests itself with acceptance tests at scale. Learning the `testdata/` + `robot/` split early will save you time on every subsequent contribution.