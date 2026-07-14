# Robot Framework — Engineer Onboarding

**Purpose:** Get a new contributor from clone to a safe first PR in days, not weeks.

**This doc extends (does not replace):**
- [`.cursor/rules/robot-framework-onboarding.mdc`](../.cursor/rules/robot-framework-onboarding.mdc) — agent behavior during coding
- [`.cursor/rules/pr-readiness.mdc`](../.cursor/rules/pr-readiness.mdc) — pre-submit review gate
- Official upstream docs: [`CONTRIBUTING.rst`](../CONTRIBUTING.rst), [`doc/userguide/`](../doc/userguide/)

**Documentation owner / Phase 1 reviewer:** Maya Chen (fictional staff engineer in the Acme scenario)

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
| Run from source | `python3 src/robot/run.py [options] tests.robot` |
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
| Architecture | [`docs/architecture.md`](architecture.md) — keyword resolution flow |
| Code | `src/robot/running/namespace.py` → `_raise_no_keyword_found()` |
| Testdata | `atest/testdata/keywords/keyword_recommendations.robot` |
| Meta-test runner | `atest/robot/keywords/keyword_recommendations.robot` |
| Readiness review | [`.cursor/rules/pr-readiness.mdc`](../.cursor/rules/pr-readiness.mdc) |

**What it demonstrates:** When Robot cannot find a keyword and has no "Did you mean" suggestions, the error message appends guidance to verify the keyword name and that required libraries or resource files are imported. Cases that already receive recommendations are unchanged.

**Verify the example still passes:**

```bash
python3 atest/run.py atest/robot/keywords/keyword_recommendations.robot
```

**Continuous Knowledge Factory (after the first contribution ships):**

| Step | Artifact |
|------|----------|
| 1. Engineer fills readiness gate (first contribution) | [PR #5](https://github.com/zestysarah/RobotFramework-Guide/pull/5) · [PR readiness template](pr-readiness-template.md) |
| 2. Run `/update-docs` on `namespace.py` | Impact map in `.cursor/rules/repository-conventions.mdc` |
| 3. Open **separate** living-docs PR | [CKF review package → PR #6](ckf-pr6-namespace-import-hint-review.md) |
| 4. Human approval before merge | **Maya Chen** (Phase 1 documentation owner) — no auto-merge |

---

## Contribution workflow (four roles)

Use the living docs and Cursor rules together:

1. **Engineer** — [`docs/module-guide.md`](module-guide.md) + `robot-framework-onboarding.mdc`
2. **PM** — scoped outcome in PR summary; user-visible change in worked example above
3. **QA** — [`docs/testing-guide.md`](testing-guide.md) regression commands
4. **DevOps** — CI section in testing guide + `.github/workflows/*_pr.yml`

Before opening a PR, run the **PR Readiness Review** (see `.cursor/rules/pr-readiness.mdc`).

---

## Pre-PR checklist

Use the full form: **[PR readiness template](pr-readiness-template.md)** — filled **first code ship** example (Jordan Lee · keyword-not-found import hint · whole SDLC) plus a blank reuse section. Maps to `.cursor/rules/pr-readiness.mdc`.

- [ ] Scope is minimal — no drive-by refactors
- [ ] `invoke format` on touched Python files
- [ ] Unit tests pass: `python utest/run.py -v <area>`
- [ ] Acceptance tests pass for affected area
- [ ] PR links issue; includes before/after for user-visible changes
- [ ] If code changed public behavior → run `/update-docs` and open doc PR for Maya Chen review
- [ ] PR readiness template filled — status **Pass** before requesting review

---

## Cursor setup

| Resource | When to use |
|----------|-------------|
| `/onboarding` command | Day 0–3 — guided path from clone to first PR |
| `/first-contribution` command | When planning a specific change — PR-ready plan |
| [PR readiness template](pr-readiness-template.md) | Before opening PR — filled first **code ship** SDLC example + reusable gate |
| `repository-conventions.mdc` | Always — repository conventions and guardrails |
| `robot-framework-onboarding.mdc` | Always — guides safe contributions |
| `pr-readiness.mdc` | Before opening PR — agent review criteria |
| `living-knowledge.mdc` | When updating engineering docs |
| `/update-docs` command | After code merge or alongside code PR |
| [Acme demo script](acme-demo-script.md) | Live technical screen — presenter walkthrough |
| [Acme 10-min reel](acme-demo-10min-reel.md) | Condensed highlight reel + terminal moments |
| [Acme prep checklist](acme-demo-prep-checklist.md) | One-page pre-flight before screen share |

---

## Escalation

- **Architecture / scope questions:** `#devel` on [Robot Framework Slack](https://slack.robotframework.org)
- **Internal onboarding docs:** Maya Chen (Phase 1 reviewer)
- **Living doc updates:** Open doc PR; do not edit docs silently in code PRs without Maya Chen's review

---

## Related

- [Architecture](architecture.md)
- [Module guide](module-guide.md)
- [Testing guide](testing-guide.md)
- [PR readiness template](pr-readiness-template.md)
- [Documentation change log](doc-change-log.md)
- [Acme demo script](acme-demo-script.md) — live screen walkthrough
