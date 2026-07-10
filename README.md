# RobotFramework-Guide

A **Cursor-native onboarding prototype** built on top of the real [Robot Framework](https://github.com/robotframework/robotframework) codebase.

Robot Framework stands in for a fictional enterprise customer (**Acme**) and its internal SDK. The demo shows how rules, reusable workflows, Agent Mode, tests, CI, and living documentation help a new engineer make a safe first contribution without reading the entire codebase.

> **Acme is a fictional mock account** created for a Solutions Architect demonstration. Names, metrics, and stakeholder roles in `challenge-assets/` are scenario artifacts, not real customers.

---

## Start here

| If you want to… | Open |
|-----------------|------|
| Understand the demo | [`docs/onboarding.md`](docs/onboarding.md) |
| See architecture for the worked example | [`docs/architecture.md`](docs/architecture.md) |
| Follow the first-PR plan | [`challenge-assets/archive/demo-artifacts/first-pr-plan.md`](challenge-assets/archive/demo-artifacts/first-pr-plan.md) |
| Review execution proof | [`challenge-assets/workflow-execution-proof.md`](challenge-assets/workflow-execution-proof.md) |
| Run documentation impact workflow | [`.cursor/commands/update-docs.md`](.cursor/commands/update-docs.md) (`/update-docs`) |

**Cursor rules:** [`.cursor/rules/`](.cursor/rules/)

---

## What Sarah added (demo layer)

These paths contain the onboarding workflow artifact:

- `docs/` — living engineering docs (architecture, module guide, testing guide)
- `.cursor/rules/` — repository conventions, PR readiness, living-docs governance
- `.cursor/commands/update-docs.md` — documentation impact command
- `challenge-assets/` — ACME scenario narrative and contribution package
- `src/robot/running/namespace.py` — worked example: keyword-not-found import-hint suffix
- `atest/testdata/keywords/keyword_recommendations.robot` — acceptance expectations for the example

---

## About contributors and git history

This repository is **not a GitHub fork**. It is a standalone repo that includes the **full upstream Robot Framework commit history** (~15,000 commits) so the prototype runs against a real, convention-heavy codebase with real tests and CI.

**What this means on GitHub:**

- The **Contributors** tab and old commits show Robot Framework maintainers — that is expected upstream history.
- **Sarah Bailey's demo work** appears in recent commits and in the paths listed above.
- Browsing `src/robot/` at random shows the upstream framework, not custom demo code.

For reviewers: judge the prototype by the **demo layer** and **recent commits**, not the entire framework tree.

---

## Clone and verify

```bash
git clone https://github.com/zestysarah/RobotFramework-Guide.git
cd RobotFramework-Guide

python3 -m pip install -r requirements-dev.txt
python3 -m pip install -r utest/requirements.txt
python3 -m pip install -r atest/requirements-run.txt

# Quick verification of the worked example
python3 atest/run.py atest/robot/keywords/keyword_recommendations.robot
```

Expected result: **53 tests, 53 passed**.

---

## What not to browse during a demo

| Path | Why |
|------|-----|
| Most of `src/robot/`, `atest/`, `utest/` | Upstream Robot Framework — realistic stand-in, not demo authorship |
| `README.rst` | Upstream project README |
| `challenge-assets/archive/mock-assessment.md` | Internal self-review (keep local only) |
| `challenge-assets/archive/interview-day-wow-guide.md` | Interview rehearsal notes (keep local only) |
| `robot-acme-onboarding-factory/` | Separate post-sales prototype (local only) |

---

## Upstream reference

Core framework documentation: [`README.rst`](README.rst), [`CONTRIBUTING.rst`](CONTRIBUTING.rst), [`doc/userguide/`](doc/userguide/).

Upstream project: https://github.com/robotframework/robotframework
