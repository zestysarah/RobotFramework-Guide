# First Contribution

Analyze a requested change, apply repository guardrails, and produce a production-ready pull request plan.

**Phase 1 human reviewer:** Maya Chen — doc changes require her approval before merge.

**Primary context:** `docs/onboarding.md`, `.cursor/rules/repository-conventions.mdc`, `.cursor/rules/pr-readiness.mdc`, `docs/module-guide.md`, `docs/testing-guide.md`

---

## Instructions

You are helping a new engineer make their first meaningful, production-ready contribution. Follow `.cursor/rules/repository-conventions.mdc` and `.cursor/rules/pr-readiness.mdc`.

### Step 1 — Understand the request

Clarify what the engineer wants to change. If vague, ask one focused question, then proceed with the best interpretation grounded in the repo.

### Step 2 — Analyze impacted files

Search the repository and list:

1. **Primary files** — where the change must happen
2. **Test files** — unit (`utest/`) and acceptance (`atest/testdata/` + `atest/robot/`)
3. **Documentation** — living docs that may need updates (`docs/`)
4. **CI paths** — which workflows will run (see `docs/testing-guide.md` CI table)

Use `git grep`, file search, and the module guide to find real paths. Do not invent modules.

### Step 3 — Identify relevant conventions

Apply rules from:

- `.cursor/rules/repository-conventions.mdc` — naming, anti-patterns, context boundaries
- `docs/architecture.md` — pipeline stage affected
- `docs/module-guide.md` — "where do I edit?" for this change type
- `docs/testing-guide.md` — test layer and commands

Find **similar examples** already in the repository and cite them.

### Step 4 — Propose smallest safe implementation

Provide a minimal plan:

1. Exact files to edit (with line ranges if known)
2. What to change and what to leave alone
3. Scope boundaries — explicitly list out-of-scope items
4. Formatting: `invoke format` on touched Python

Prefer additive changes over rewrites. No drive-by refactors.

### Step 5 — Identify tests

| Change type | Minimum verification |
|-------------|---------------------|
| `src/robot/running/namespace.py` | `python atest/run.py atest/robot/keywords/keyword_recommendations.robot` |
| `src/robot/utils/recommendations.py` | `python utest/run.py -v utils` + targeted atest |
| `src/robot/parsing/` | `python utest/run.py -v parsing` + `atest/robot/parsing/...` |
| `src/robot/libraries/` | `utest/` + `atest/robot/standard_libraries/...` |
| `src/web/` | `cd src/web && npm test` |
| Docs only | No code tests; Maya Chen reviews accuracy |

State whether new testdata + meta-test cases are needed (acceptance two-layer pattern).

### Step 6 — Identify CI checks

List workflows that will trigger on the PR:

- `unit_tests_pr.yml` — if `src/**` or `utest/**` changed
- `acceptance_tests_cpython_pr.yml` — if `src/**` or `atest/**` changed
- `web_tests.yml` — if `src/web/**` changed
- `acme-onboarding-validation.yml` — if demo paths changed

### Step 7 — Documentation impact

If behavior or conventions change, recommend `/update-docs` and a separate doc PR for Maya Chen to review. Do not bundle silent doc edits in code PRs.

### Step 8 — PR readiness gate

Run the **PR Readiness Review** per `.cursor/rules/pr-readiness.mdc`. Return Pass or Needs Work with findings.

---

## Output template

Return to the user:

```markdown
## First contribution plan

### Request summary
- **Goal:** ...
- **Risk level:** Low / Medium / High

### Impacted files
| File | Role |
|------|------|
| ... | implementation |
| ... | test |

### Relevant conventions
- Architecture stage: ...
- Similar example: ...
- Anti-patterns to avoid: ...

### Implementation plan
1. ...
2. ...
**Out of scope:** ...

### Test plan
| Command | Expected result |
|---------|-----------------|
| ... | ... |

### CI checks
- [ ] unit_tests_pr.yml
- [ ] acceptance_tests_cpython_pr.yml
- [ ] acme-onboarding-validation.yml
- [ ] (others as applicable)

### Documentation impact
- [ ] No doc update needed — reason: ...
- [ ] Run `/update-docs` → reviewer: Maya Chen

### PR readiness
- **Status:** Pass / Needs Work
- **Findings:** ...

### PR summary (ready to paste)
## Summary
- ...

## Test plan
- [ ] ...

## Human approval
- Doc changes: Maya Chen (if applicable)
```

---

## Related commands and rules

- `/onboarding` — guided path from clone to first PR
- `/update-docs` — documentation impact after code changes
- `@repository-conventions` — always-on convention guidance
- `@living-knowledge` — continuous knowledge factory behavior
- `@pr-readiness` — pre-submit review gate
