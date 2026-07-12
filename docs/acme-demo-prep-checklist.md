# Acme Demo — Pre-Flight Checklist

One page. Complete **15 minutes before** screen share.

**Reel script:** [acme-demo-10min-reel.md](acme-demo-10min-reel.md) · **Full script:** [acme-demo-script.md](acme-demo-script.md)

---

## Environment

- [ ] Cursor open on branch **`demo/acme-continuous-knowledge-factory`**
- [ ] Terminal at repo root: `/Users/sarah/robotframework` (or your clone path)
- [ ] Dependencies installed:

```bash
python3 -m pip install -r requirements-dev.txt -r utest/requirements.txt -r atest/requirements-run.txt
```

- [ ] Quick smoke (optional): `python3 src/robot/run.py --version` — prints `Robot Framework 7.5.dev1`; **exit code 251 is normal** (Robot uses 251 for `--version` / `--help`)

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

# 3. Before/after diff — needs feature-commit history (see troubleshooting)
git fetch origin --depth=500 2>/dev/null || true
git diff 99d5b8a41..a774a9cf0 -- src/robot/running/namespace.py
```

**Pass criteria**

| # | Command | Pass when |
|---|---------|-----------|
| 1 | Acceptance suite | `53 tests, 53 passed, 0 failed` and exit `0` |
| 2 | Live error demo | Line contains `Verify the keyword name and that required libraries or resource files are imported.` and exit `1` |
| 3 | Git diff | Shows `_raise_no_keyword_found` change (`raise KeywordError(message)` → import-hint suffix) |

**Commits for command 3:** `99d5b8a41` (before) → `a774a9cf0` (Add import-hint suffix to generic keyword-not-found errors).

---

## Troubleshooting

| Symptom | Fix |
|---------|-----|
| `fatal: bad revision '99d5b8a41..a774a9cf0'` | Shallow clone — run `git fetch origin --depth=500` then retry command 3 |
| `No such file or directory: docs/demo/keyword-not-found.robot` | Pull latest: `git pull origin demo/acme-continuous-knowledge-factory` |
| Acceptance suite exit `6` (not 53 passed) | Pull latest (fix in `e88d8c0a5`) and rerun command 1 |
| Smoke test exit `251` | **Expected** — Robot Framework uses 251 for `--version` |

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
