# Acme Demo — Pre-Flight Checklist

One page. Complete **15 minutes before** screen share.

**Reel script:** [acme-demo-10min-reel.md](acme-demo-10min-reel.md) · **Full script:** [acme-demo-script.md](acme-demo-script.md)

---

## Environment

- [ ] Cursor open on branch **`demo/acme-continuous-knowledge-factory`**
- [ ] Terminal at repo root: `/Users/sarah/robotframework` (or your clone path)
- [ ] Dependencies installed (`requirements-dev.txt`, `utest/requirements.txt`, `atest/requirements-run.txt`)
- [ ] Quick smoke (optional): `python3 src/robot/run.py --version`

---

## Pre-staged tabs

| # | Tab | File / URL |
|---|-----|------------|
| 1 | Cursor — rules | `.cursor/rules/repository-conventions.mdc` |
| 2 | Cursor — code | `src/robot/running/namespace.py` (lines 301–326) |
| 3 | Cursor — docs | `docs/onboarding.md` |
| 4 | Cursor — architecture | `docs/architecture.md` (Keyword resolution section) |
| 5 | Browser | https://github.com/zestysarah/RobotFramework-Guide/pull/3 |
| 6 | Browser | PR #3 → **Checks** → **Acme Onboarding Validation** (confirm green) |

---

## Verified terminal commands (run once before demo)

```bash
# 1. Full suite — expect 53 passed, exit 0 (~3 sec)
python3 atest/run.py atest/robot/keywords/keyword_recommendations.robot

# 2. Live error message — expect FAIL with import hint, exit 1
python3 rundevel.py run --name "Keyword Not Found Demo" docs/demo/keyword-not-found.robot

# 3. Before/after diff — instant, no network
git diff 168dfc259..a774a9cf0 -- src/robot/running/namespace.py
```

---

## URLs (bookmark)

| Resource | URL |
|----------|-----|
| Repo | https://github.com/zestysarah/RobotFramework-Guide |
| PR #3 | https://github.com/zestysarah/RobotFramework-Guide/pull/3 |
| Clone | `git clone https://github.com/zestysarah/RobotFramework-Guide.git` |

---

## Do NOT

- [ ] **Do not click "Update branch" on PR #3** — reintroduces anonymous org placeholders
- [ ] Do not browse random upstream `src/robot/` during the demo
- [ ] Do not run the full upstream acceptance suite live

---

## Slash commands / agent backup

If `/onboarding`, `/first-contribution`, or `/update-docs` fail, paste prompts from [acme-demo-10min-reel.md](acme-demo-10min-reel.md#copy-paste-chat-prompts).

---

## Close checklist (after demo)

- [ ] Mentioned three outcomes: onboarding, contribution, Knowledge Factory
- [ ] Showed 53/53 test pass (live or CI screenshot)
- [ ] Mentioned Maya Chen human approval for doc changes
