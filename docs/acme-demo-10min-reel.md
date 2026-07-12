# Acme Demo — 10-Minute Highlight Reel

**Presenter:** Sarah  
**Audience:** Cursor technical screen reviewers  
**Duration:** 10 minutes (hard stop)  
**Branch:** `demo/acme-continuous-knowledge-factory`  
**PR:** https://github.com/zestysarah/RobotFramework-Guide/pull/3  
**Full script:** [acme-demo-script.md](acme-demo-script.md) (25 min) · **Pre-flight:** [acme-demo-prep-checklist.md](acme-demo-prep-checklist.md)

---

## Problem (say first — 30 sec)

> "New engineers at Acme take too long to understand a large, convention-heavy internal library and make a meaningful, production-ready contribution. Senior engineers get interrupted constantly for architecture, testing, and CI questions."

> "Today I'll show three connected solutions in Cursor: **understand the ecosystem**, **make a meaningful contribution**, and **keep docs in sync with code**."

---

## Pre-staged tabs (open before screen share)

| Tab | What | Why |
|-----|------|-----|
| **Cursor** | Branch `demo/acme-continuous-knowledge-factory`, repo root | Agent + terminal |
| **Cursor split** | `.cursor/rules/repository-conventions.mdc` | Solution 1 anchor |
| **Cursor split** | `src/robot/running/namespace.py` → lines 301–326 | Solution 2 anchor |
| **Cursor split** | `docs/onboarding.md` | Entry point |
| **Browser** | [PR #3](https://github.com/zestysarah/RobotFramework-Guide/pull/3) | CI + close |
| **Browser** | PR #3 → **Checks** → Acme Onboarding Validation (green) | Backup if live test slow |
| **Terminal** | `cd` to repo root, prompt ready | Live test run |

**Do not click "Update branch" on the PR** — it reintroduces anonymous org placeholders and breaks guardrails.

---

## Minute-by-minute run of show

| Time | Beat | Screen | Talk track (concise) |
|------|------|--------|----------------------|
| **0:00–0:30** | Hook | Cursor chat or title slide | Problem statement above. |
| **0:30–1:00** | Frame | `README.md` → Demo layer | "We didn't replace upstream docs. We added a living layer — rules, commands, and engineering docs grounded in real paths." |
| **1:00–2:30** | Rules | `repository-conventions.mdc` | "Rules encode what seniors repeat in Slack — smallest safe diff, real paths only, human approval before doc merge." Point to **Approved context boundaries** and **Common anti-patterns**. |
| **2:30–4:00** | Onboarding | Run `/onboarding` (or paste prompt below) | "The agent follows our command file, not improvisation." Highlight: reading path, safe first task table, worked example in `namespace.py`. |
| **4:00–4:30** | Architecture | `docs/architecture.md` → Keyword resolution | "This is the whiteboard mental model — now in the repo." |
| **4:30–5:00** | Scenario | Chat | "A new engineer wants to improve keyword-not-found when there are no 'Did you mean' suggestions." |
| **5:00–6:30** | First contribution | Run `/first-contribution` (or paste prompt) + tabs on `namespace.py`, test files | "PR description draft before a line of code — impacted files, tests, CI, Pass/Needs Work gate." |
| **6:30–7:00** | Before / after | Terminal + `namespace.py` | Show old vs new error (Terminal Moment 2 below). |
| **7:00–7:45** | Prove it | Terminal | Run 53-test suite (Terminal Moment 1). "Narrowest reliable test, not the whole upstream suite." |
| **7:45–8:15** | CI | Browser → PR #3 Checks | "Production-ready means CI passes — Acme workflow validates guardrails and the worked example." |
| **8:15–9:15** | Knowledge Factory | Run `/update-docs` + `git diff` (Terminal Moment 3) | "Code merged Friday, onboarding stale Monday — the factory closes that loop. Agent stops; Maya Chen approves." |
| **9:15–9:45** | Governance | `docs/doc-change-log.md` or CI artifact | "Auditable trail — trigger PR, doc PR, reviewer, summary." |
| **9:45–10:00** | Close | Cursor or PR | Three outcomes: self-serve onboarding, PR-ready contributions, docs stay current with human review. |

---

## Terminal moments (copy-paste)

### Moment 1 — Full acceptance suite (53 passed)

**Say:** "We run the narrowest test that covers the worked example."

```bash
python3 atest/run.py atest/robot/keywords/keyword_recommendations.robot
```

**Verified output (Python 3.9.6, macOS):**

```
Running suite 'Keyword Recommendations' with 53 tests.
====================================================================================================
.....................................................
====================================================================================================
Run suite 'Keyword Recommendations' with 53 tests in ~2 seconds.

PASSED
53 tests, 53 passed, 0 failed
```

Exit code: `0`. Takes ~3 seconds locally.

---

### Moment 2 — Before / after keyword-not-found error

**Say:** "Only the no-recommendation cases get the import hint. 'Did you mean' cases are unchanged."

#### After (live — current branch)

```bash
python3 rundevel.py run --name "Keyword Not Found Demo" docs/demo/keyword-not-found.robot
```

**Expected terminal line (test FAIL is correct — we want to see the message):**

```
No keyword with name 'This Keyword Does Not Exist Anywhere' found. Verify the keyword name and that required libraries or resource files are imported.
```

Exit code: `1` (expected — the test documents a failure).

**Alternative** (uses upstream testdata, same message shape):

```bash
python3 rundevel.py run --test "Non Existing Implicit Keyword 1" atest/testdata/keywords/keyword_not_found.robot
```

#### Before (static — no checkout needed)

**Say:** "Before the change, users only saw this — no import guidance."

```
No keyword with name 'This Keyword Does Not Exist Anywhere' found.
```

Show the code diff (instant after history fetch):

```bash
git fetch origin --depth=500 2>/dev/null || true
git diff 99d5b8a41..a774a9cf0 -- src/robot/running/namespace.py
```

**Commits:** `99d5b8a41` (before) → `a774a9cf0` (import-hint feature). If you see `bad revision`, deepen history with `git fetch origin --depth=500`.

**Key lines in diff:** `raise KeywordError(message)` → suffix with `Verify the keyword name and that required libraries or resource files are imported.`

**Optional:** Point at `_raise_no_keyword_found()` in `namespace.py` lines 323–326.

---

### Moment 3 — Diff for Knowledge Factory (update-docs)

**Say:** "The agent maps changed paths to doc sections — same table seniors carry in their heads."

If `main...HEAD` shows no `namespace.py` diff (change already on `main`), use the worked-example commits:

```bash
git fetch origin --depth=500 2>/dev/null || true
git diff 99d5b8a41..a774a9cf0 -- src/robot/running/namespace.py
```

Or show branch diff for the demo layer:

```bash
git diff main...HEAD --stat -- docs/ .cursor/
```

Then run `/update-docs` (or paste prompt below).

---

## Copy-paste chat prompts

### `/onboarding` fallback

```
Follow .cursor/commands/onboarding.md. I'm a new engineer at Acme.
Walk me from clone to a safe first PR. Use only repository context.
```

### `/first-contribution` fallback

```
Follow .cursor/commands/first-contribution.md.
I want to improve the keyword-not-found error when there are no "Did you mean"
suggestions. Smallest safe plan, impacted files, tests, CI, PR summary.
```

### `/update-docs` fallback

```
Follow .cursor/commands/update-docs.md.
Analyze git diff 99d5b8a41..a774a9cf0 for src/robot/running/namespace.py.
Identify impacted docs, draft minimal updates, produce a review package for Maya Chen.
Do not commit without approval.
```

---

## Fallback if live agent / slash command fails

| If… | Do… |
|-----|-----|
| Slash command missing | Paste prompts from section above |
| Agent slow (>60 sec) | Skip to pre-opened files; read talk tracks from this doc |
| Agent hallucinates paths | Point to `repository-conventions.mdc` **Approved context boundaries** |
| Live test slow | Show last green Acme CI run; quote "53 passed" from this doc |
| Before/after demo fails | Read static before message + show `git diff 99d5b8a41..a774a9cf0` (run `git fetch origin --depth=500` first if shallow) |
| Acme CI red | Explain "Update branch" regression; reference fix commit `0151c2a47` |
| Asked about 15k commits | "Upstream history on purpose — judge the demo layer: `docs/`, `.cursor/`, one worked code change." |

---

## What NOT to browse live

- Random `src/robot/` files (upstream, not demo-authored)
- Full `atest/` or `utest/` trees
- `README.rst` (upstream)

**Say:** "The demo layer is `docs/`, `.cursor/`, and one worked code change in `namespace.py`."

---

## Related

- [Full 25-minute script](acme-demo-script.md)
- [Pre-flight checklist](acme-demo-prep-checklist.md)
- [Onboarding](onboarding.md)
- [PR #3](https://github.com/zestysarah/RobotFramework-Guide/pull/3)
