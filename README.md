# RobotFramework-Guide

A **Cursor-native onboarding prototype** built on top of the real [Robot Framework](https://github.com/robotframework/robotframework) codebase.

Robot Framework stands in for a fictional enterprise customer (**Acme**) and its internal SDK. The demo shows how rules, slash commands, Agent Mode, tests, CI, and living documentation help a new engineer make a safe first contribution without reading the entire codebase.

> **Acme is a fictional mock account** used in this demonstration. Stakeholder names in the docs are scenario artifacts, not real customers.

---

## Start here

| If you want to… | Open |
|-----------------|------|
| Run onboarding workflow | [`.cursor/commands/onboarding.md`](.cursor/commands/onboarding.md) (`/onboarding`) |
| Plan a first contribution | [`.cursor/commands/first-contribution.md`](.cursor/commands/first-contribution.md) (`/first-contribution`) |
| Understand the demo | [`docs/onboarding.md`](docs/onboarding.md) |
| See architecture for the worked example | [`docs/architecture.md`](docs/architecture.md) |
| Review module and test guidance | [`docs/module-guide.md`](docs/module-guide.md), [`docs/testing-guide.md`](docs/testing-guide.md) |
| Run documentation impact workflow | [`.cursor/commands/update-docs.md`](.cursor/commands/update-docs.md) (`/update-docs`) |
| **Presenter demo script** | [`docs/acme-demo-script.md`](docs/acme-demo-script.md) |

**Cursor rules:** [`.cursor/rules/`](.cursor/rules/)

---

## Demo layer

These paths contain the onboarding workflow artifact:

- `docs/` — living engineering docs (architecture, module guide, testing guide)
- `.cursor/rules/` — repository conventions, PR readiness, living knowledge governance
- `.cursor/commands/` — `/onboarding`, `/first-contribution`, and `/update-docs` slash commands
- `src/robot/running/namespace.py` — worked example: keyword-not-found import-hint suffix
- `atest/testdata/keywords/keyword_recommendations.robot` — acceptance expectations for the example

---

## About contributors and git history

This repository is **not a GitHub fork**. It is a standalone repo that includes the **full upstream Robot Framework commit history** (~15,000 commits) so the prototype runs against a real, convention-heavy codebase with real tests and CI.

**What this means on GitHub:**

- The **Contributors** tab and old commits show Robot Framework maintainers — that is expected upstream history.
- **Demo work** appears in recent commits and in the paths listed above.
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

---

## Upstream reference

Core framework documentation: [`README.rst`](README.rst), [`CONTRIBUTING.rst`](CONTRIBUTING.rst), [`doc/userguide/`](doc/userguide/).

Upstream project: https://github.com/robotframework/robotframework
