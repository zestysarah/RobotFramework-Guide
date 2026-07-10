# Robot Framework — Engineer Onboarding

**Purpose:** Get a new contributor from clone to a safe first PR in days, not weeks.

**This doc extends (does not replace):**
- [`.cursor/rules/robot-framework-onboarding.mdc`](../.cursor/rules/robot-framework-onboarding.mdc) — agent behavior during coding
- [`.cursor/rules/pr-readiness.mdc`](../.cursor/rules/pr-readiness.mdc) — pre-submit review gate
- [`challenge-assets/archive/demo-artifacts/`](../challenge-assets/archive/demo-artifacts/) — worked contribution package
- Official upstream docs: [`CONTRIBUTING.rst`](../CONTRIBUTING.rst), [`doc/userguide/`](../doc/userguide/)

**Documentation owner / reviewer:** Maya Chen (demo role — fictional staff engineer in the Acme scenario)

---

## Day 0: Environment (30 minutes)

```bash
git clone https://github.com/zestysarah/RobotFramework-Guide.git
cd RobotFramework-Guide
python3 -m pip install -r requirements-dev.txt
python3 -m pip install -r utest/requirements.txt
python3 -m pip install -r atest/requirements-run.txt

# Verify
python3 src/robot/run.py --version
python3 utest/run.py -v utils          # quick smoke
./rundevel.py atest/testdata/keywords/keyword_recommendations.robot
```

| Goal | Command |
|------|---------|
| Run from source | `python src/robot/run.py [options] tests.robot` |
| Fast manual check | `./rundevel.py atest/testdata/...` |
| Format before PR | `invoke format` |

---

## Day 1: Read (2 hours)

1. Skim [`README.rst`](../README.rst) and [`CONTRIBUTING.rst`](../CONTRIBUTING.rst)
2. Read [Architecture overview](architecture.md) — execution pipeline
3. Read [Module guide](module-guide.md) — where to edit for your change type
4. Read [Testing guide](testing-guide.md) — utest vs atest vs web tests

**Mental model:** Robot Framework tests itself. Learn the `atest/testdata/` + `atest/robot/` split early.

---

## Day 2–3: First contribution (safe paths)

| Task type | Where | Risk |
|-----------|-------|------|
| User Guide typo/clarity | `doc/userguide/src/` | Low |
| Standard library docstring | `src/robot/libraries/*.py` | Low |
| Acceptance test for a bug | `atest/testdata/` + `atest/robot/` | Medium |
| Error message improvement | See worked example below | Medium |
| Core execution engine | `src/robot/running/` | High — pair with maintainer |

Look for GitHub labels: `good first issue`, `help wanted`.

---

## Worked example: keyword-not-found messaging

This repo includes a **completed demo first PR** you can study (not re-do):

| Artifact | Path |
|----------|------|
| Implementation plan | [`challenge-assets/archive/demo-artifacts/first-pr-plan.md`](../challenge-assets/archive/demo-artifacts/first-pr-plan.md) |
| Code | `src/robot/running/namespace.py` → `_raise_no_keyword_found()` |
| Testdata | `atest/testdata/keywords/keyword_recommendations.robot` |
| Meta-test runner | `atest/robot/keywords/keyword_recommendations.robot` |
| Readiness review | [`challenge-assets/archive/demo-artifacts/pr-readiness-review.md`](../challenge-assets/archive/demo-artifacts/pr-readiness-review.md) |

**What it demonstrates:** When Robot cannot find a keyword and has no "Did you mean" suggestions, the error message appends guidance to verify the keyword name and that required libraries or resource files are imported. Cases that already receive recommendations are unchanged.

**Verify the example still passes:**

```bash
python atest/run.py atest/robot/keywords/keyword_recommendations.robot
```

---

## Contribution workflow (four roles)

Use the [Platform Contribution Workflow](../challenge-assets/archive/demo-artifacts/platform-workflow.md):

1. **Engineer** — implementation plan (`first-pr-plan.md` template)
2. **PM** — acceptance criteria (`release-impact.md`)
3. **QA** — regression scenarios
4. **DevOps** — CI impact and pre-PR commands

Before opening a PR, run the **PR Readiness Review** (see `.cursor/rules/pr-readiness.mdc`).

---

## Pre-PR checklist

- [ ] Scope is minimal — no drive-by refactors
- [ ] `invoke format` on touched Python files
- [ ] Unit tests pass: `python utest/run.py -v <area>`
- [ ] Acceptance tests pass for affected area
- [ ] PR links issue; includes before/after for user-visible changes
- [ ] If code changed public behavior → run `/update-docs` and open doc PR for Maya review

---

## Cursor setup

| Resource | When to use |
|----------|-------------|
| `robot-framework-onboarding.mdc` | Always — guides safe contributions |
| `pr-readiness.mdc` | Before opening PR |
| `living-docs.mdc` | When updating engineering docs |
| `/update-docs` command | After code merge or alongside code PR |

---

## Escalation

- **Architecture / scope questions:** `#devel` on [Robot Framework Slack](https://slack.robotframework.org)
- **Internal onboarding docs:** Maya Chen
- **Living doc updates:** Open doc PR; do not edit docs silently in code PRs without review

---

## Related

- [Architecture](architecture.md)
- [Module guide](module-guide.md)
- [Testing guide](testing-guide.md)
- [Documentation change log](doc-change-log.md)
