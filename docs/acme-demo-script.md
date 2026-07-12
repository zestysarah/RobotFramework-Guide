# Acme Technical Screen — Live Demo Script

**Presenter:** Sarah  
**Audience:** Cursor technical screen reviewers  
**Customer:** Acme (fictional) — large, convention-heavy internal library  
**Duration:** ~25 minutes (with 5-minute buffer)  
**Short reel:** [10-minute highlight reel](acme-demo-10min-reel.md) · [Pre-flight checklist](acme-demo-prep-checklist.md)  
**Repo:** https://github.com/zestysarah/RobotFramework-Guide  
**PR:** https://github.com/zestysarah/RobotFramework-Guide/pull/3

### Where to be (legend)

Throughout this script, **Where:** labels tell the presenter which surface should be active:

| Label | Surface |
|-------|---------|
| **Cursor** | IDE — editor, file tree, Agent chat |
| **Browser** | GitHub — PR page, Checks tab, Actions |
| **Terminal** | Shell in repo root (Cursor integrated terminal or external) |

Some steps use more than one surface; order is listed left to right (e.g. **Terminal → Cursor**).

---

## Problem statement (say this first)

**Where:** Cursor (any view — narration only)

> "New engineers at Acme take too long to understand a large, convention-heavy internal library and make a meaningful, production-ready contribution. Senior engineers get interrupted constantly for architecture, testing, and CI questions."

**Today I'll show three connected solutions in Cursor:**

1. **Understand the ecosystem** — rules + docs + commands, no senior-engineer interrupts
2. **Make a meaningful contribution** — guardrails, tests, CI, PR-ready output
3. **Continuous Knowledge Factory** — code changes trigger doc updates + human review

---

## Pre-flight checklist (do before the screen)

- [ ] **[Cursor]** Cursor open on `demo/acme-continuous-knowledge-factory` branch (or `main` after merge)
- [ ] **[Terminal]** Terminal ready in repo root
- [ ] **[Browser]** Browser tab: [PR #3](https://github.com/zestysarah/RobotFramework-Guide/pull/3)
- [ ] **[Browser]** Browser tab: PR **Checks** → confirm **Acme Onboarding Validation** is green
- [ ] **[Terminal]** Quick local verify (optional backup if CI is slow):

```bash
python3 atest/run.py atest/robot/keywords/keyword_recommendations.robot
# Expected: 53 tests, 53 passed
```

- [ ] **[Browser]** **Do not click "Update branch" on the PR** — it reintroduces anonymous org placeholders and breaks guardrails

---

## What NOT to browse live

**Where:** Cursor (narration — stay out of these paths)

| Path | Why |
|------|-----|
| Random files under `src/robot/` | Upstream Robot Framework — realistic but not demo-authored |
| `README.rst` | Upstream project README |
| Full `atest/` or `utest/` tree | Too large; use the narrow worked example only |

**Say:** "This repo embeds real upstream history on purpose — the demo layer is `docs/`, `.cursor/`, and one worked code change."

---

# Solution 1: Understand the Ecosystem (~8 min)

**Where:** Cursor  
**Goal:** Show how a new engineer learns architecture, conventions, testing, and CI without pinging seniors.

## 1.1 Frame the knowledge layer (1 min)

**Where:** Cursor (editor)

**Open:** `README.md` → scroll to **Demo layer**

**Say:**
> "We didn't replace upstream docs. We added a living layer on top — Cursor Rules, slash commands, and engineering docs grounded in real paths."

**Point to:**
- `docs/onboarding.md` — entry point
- `.cursor/rules/` — always-on guardrails
- `.cursor/commands/` — repeatable workflows

## 1.2 Show Cursor Rules (2 min)

**Where:** Cursor (editor — split view)

**Open in split view:**

| File | One-line purpose |
|------|------------------|
| `.cursor/rules/repository-conventions.mdc` | Naming, anti-patterns, context boundaries |
| `.cursor/rules/living-knowledge.mdc` | Doc impact map, review package, Maya Chen approval |
| `.cursor/rules/pr-readiness.mdc` | Pre-submit PR gate |

**Say:**
> "Rules encode what seniors would otherwise repeat in Slack — smallest safe diff, real paths only, no invented APIs, human approval before doc merge."

**Highlight in `repository-conventions.mdc`:**
- **Approved context boundaries** table (in scope / out of scope)
- **Common anti-patterns** (e.g. changing error strings without updating atest)
- **Human approval before merge** → Maya Chen

## 1.3 Run `/onboarding` (4 min)

**Where:** Cursor (Agent chat → editor)

**In Cursor chat, run the command:** `/onboarding`

**Or paste this prompt if slash commands aren't configured:**

```
Follow .cursor/commands/onboarding.md. I'm a new engineer at Acme.
Walk me from clone to a safe first PR. Use only repository context.
```

**While Agent responds, narrate:**
> "The agent isn't improvising — it's following our command file, which points to real docs and real test commands."

**When output appears, walk through:**
1. **Environment** — clone URL `zestysarah/RobotFramework-Guide`, pip installs
2. **Reading path** — `docs/architecture.md` → `module-guide.md` → `testing-guide.md`
3. **Safe first task table** — low/medium/high risk paths
4. **Worked example** — keyword-not-found in `namespace.py`

**Open:** `docs/architecture.md` → **Keyword resolution** section

**Say:**
> "This is the mental model a senior would draw on a whiteboard — now it's in the repo and the agent uses it."

## 1.4 Quick doc tour (1 min)

**Where:** Cursor (editor)

**Skim:** `docs/module-guide.md` — "where do I edit?"  
**Skim:** `docs/testing-guide.md` — utest vs atest two-layer pattern

**Say:**
> "Day 0–3 path is documented. The agent and the human read the same sources."

---

# Solution 2: Make a Meaningful Contribution (~10 min)

**Where:** Cursor → Terminal → Browser  
**Goal:** Show Agent Mode producing a production-ready plan with tests, CI, and PR guardrails.

## 2.1 Set the scenario (30 sec)

**Where:** Cursor (narration only)

**Say:**
> "A new engineer wants to improve the keyword-not-found error message. Let's use `/first-contribution` — not to re-implement our completed demo, but to show how Cursor plans any change safely."

## 2.2 Run `/first-contribution` (5 min)

**Where:** Cursor (Agent chat + editor tabs)

**In Cursor chat:**

```
/first-contribution

I want to improve the keyword-not-found error when Robot can't find a keyword
and has no "Did you mean" suggestions. What's the smallest safe change,
what files are impacted, what tests do I run, and what CI will trigger?
```

**While Agent works, open these files in tabs (visual anchor):**
- `src/robot/running/namespace.py` — `_raise_no_keyword_found()` (~lines 301–326)
- `atest/testdata/keywords/keyword_recommendations.robot`
- `atest/robot/keywords/keyword_recommendations.robot`

**When output appears, highlight:**
| Section | What to point out |
|---------|-------------------|
| Impacted files | Real paths, not invented |
| Similar examples | Existing pattern in repo |
| Implementation plan | Smallest safe diff |
| Test plan | `python atest/run.py atest/robot/keywords/keyword_recommendations.robot` |
| CI checks | `acme-onboarding-validation.yml` + upstream PR workflows |
| PR readiness | Pass / Needs Work gate |

**Say:**
> "This is the PR description draft — scope, tests, risks, checklist — before a line of code is written."

## 2.3 Show the completed worked example (2 min)

**Where:** Cursor (editor)

**Say:**
> "We already shipped this change in the repo. Let me show the finished artifact."

**In `namespace.py`, show:**

```python
raise KeywordError(
    f"{message} Verify the keyword name and that required libraries or "
    f"resource files are imported."
)
```

**Say:**
> "Only the no-recommendation cases get the suffix. 'Did you mean' cases are unchanged — that's the blast-radius thinking in `testing-guide.md`."

## 2.4 Run the narrow test live (2 min)

**Where:** Terminal

**In terminal:**

```bash
python3 atest/run.py atest/robot/keywords/keyword_recommendations.robot
```

**Say:**
> "53 tests, 53 passed — we run the narrowest reliable test, not the entire upstream suite."

## 2.5 Show PR + CI (30 sec)

**Where:** Browser

**Switch to browser:** [PR #3](https://github.com/zestysarah/RobotFramework-Guide/pull/3)

**Say:**
> "Production-ready means CI passes. Our Acme workflow validates guardrails, docs, and the worked example."

---

# Solution 3: Continuous Knowledge Factory (~7 min)

**Where:** Cursor → Terminal → Browser  
**Goal:** Show code changes triggering doc updates, a review package, and human approval.

## 3.1 Frame the problem (30 sec)

**Where:** Cursor (editor)

**Say:**
> "Code merged Friday. Onboarding doc stale Monday. New engineer follows outdated test commands. The Knowledge Factory closes that loop."

**Open:** `.cursor/rules/living-knowledge.mdc` → **Impact map**

## 3.2 Run `/update-docs` against a real diff (4 min)

**Where:** Terminal → Cursor (Agent chat)

**In terminal, show the diff:**

```bash
git diff main...HEAD -- src/robot/running/namespace.py
```

**In Cursor chat:**

```
/update-docs

Analyze the current branch diff against main. Identify impacted onboarding,
architecture, module, and testing docs. Draft only the necessary updates,
produce a review package, and recommend Maya Chen as Phase 1 reviewer.
Do not commit without my approval.
```

**While Agent works, say:**
> "The agent maps changed paths to doc sections — same table seniors carry in their heads."

**When review package appears, walk through:**
1. **Impact analysis table** — changed file → doc section
2. **Proposed diffs** — smallest doc changes only
3. **Plain-language summary** — readable by PM/QA
4. **Reviewer: Maya Chen**
5. **Human approval required: Yes**

**Say:**
> "The agent stops. It doesn't silently rewrite docs. Maya reviews and approves."

## 3.3 Show the governance trail (1 min)

**Where:** Cursor (editor)

**Open:** `docs/doc-change-log.md`

**Say:**
> "Every doc update is auditable — trigger PR, doc PR, reviewer, one-sentence summary."

## 3.4 Show Acme CI artifact (1 min)

**Where:** Browser

**In PR Checks → Acme Onboarding Validation → PR Readiness Summary**

**Or:** download artifact `acme-pr-readiness-summary`

**Read aloud:**
- Overall: **PASS**
- Human approval required: **Yes**
- Recommended reviewer: **Maya Chen**

**Say:**
> "CI doesn't replace Maya — it enforces that the review package exists and the repo is demo-ready."

## 3.5 Maya's approval step (30 sec)

**Where:** Cursor (narration only)

**Say:**
> "In production, Maya Chen is Phase 1 for doc and governance changes. She approves the review package in the doc PR. Code PRs go through the PR readiness gate separately. Two tracks, one standard."

---

# Close (~2 min)

**Where:** Cursor (narration only)

## Outcome summary

**Say:**
> "Three connected outcomes:
> 1. **Onboarding** — new engineers self-serve architecture, conventions, and CI from the repo
> 2. **Contribution** — Agent Mode produces scoped plans, real tests, and PR-ready summaries
> 3. **Knowledge Factory** — code changes surface doc impact, generate review packages, and require human approval
>
> Result: faster time to first meaningful PR, without sacrificing testing, governance, or review quality."

## If asked "what would you do next?"

**Say:**
- Merge PR #3 into `main` (fixes anonymous org placeholders on default branch)
- Add more worked examples using the same pattern
- Wire Slack notification when `acme-pr-readiness-summary` artifact uploads
- Phase 2 reviewer routing by code path (beyond Maya for docs)

---

# Backup plans

**Where:** Reference — switch to the surface noted in each row

| If this happens… | Do this… | Where |
|------------------|----------|-------|
| Acme CI still running | Show local test command (53/53); open prior green run in Actions | Terminal → Browser |
| Agent is slow | Show pre-generated output from command files directly | Cursor |
| Slash commands not set up | Paste prompts from **Or paste this prompt** blocks above | Cursor |
| Someone asks about 15k commits | "Upstream history on purpose — judge the demo layer" | Cursor (narration) |
| Guardrails failed | Explain org-placeholder regression from "Update branch"; show fix commit `0151c2a47` | Browser → Cursor |

---

# Quick-reference prompts (copy-paste)

**Where:** Cursor (Agent chat)

### Onboarding
```
Follow .cursor/commands/onboarding.md. I'm a new engineer at Acme.
Walk me from clone to a safe first PR. Use only repository context.
```

### First contribution
```
Follow .cursor/commands/first-contribution.md.
I want to improve the keyword-not-found error when there are no "Did you mean"
suggestions. Smallest safe plan, impacted files, tests, CI, PR summary.
```

### Update docs
```
Follow .cursor/commands/update-docs.md.
Analyze git diff main...HEAD. Identify impacted docs, draft minimal updates,
produce a review package for Maya Chen. Do not commit without approval.
```

### PR readiness
```
Follow .cursor/rules/pr-readiness.mdc.
Review the worked example change in namespace.py and its tests.
Return Pass or Needs Work with a final checklist.
```

---

## Related

**Where:** Cursor or Browser (reference links — not part of live demo)

- [10-minute highlight reel](acme-demo-10min-reel.md)
- [Pre-flight checklist](acme-demo-prep-checklist.md)
- [Onboarding](onboarding.md)
- [Architecture](architecture.md)
- [Testing guide](testing-guide.md)
- [Documentation change log](doc-change-log.md)
- [PR #3](https://github.com/zestysarah/RobotFramework-Guide/pull/3)
