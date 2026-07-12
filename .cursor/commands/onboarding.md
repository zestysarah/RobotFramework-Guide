# Onboarding

Guide a new contributor from clone to a safe first PR using the living docs and Cursor rules in this repository.

**Phase 1 human reviewer:** Maya Chen — all doc PRs require her approval before merge.

**Primary context:** `docs/onboarding.md`, `.cursor/rules/repository-conventions.mdc`, `.cursor/rules/robot-framework-onboarding.mdc`, `.cursor/rules/pr-readiness.mdc`

---

## Instructions

You are helping a new engineer onboard to Robot Framework in this demo repository. Follow `.cursor/rules/robot-framework-onboarding.mdc`.

### Step 1 — Confirm environment

Verify or guide setup from `docs/onboarding.md` (Day 0):

```bash
git clone https://github.com/zestysarah/RobotFramework-Guide.git
cd RobotFramework-Guide
python3 -m pip install -r requirements-dev.txt
python3 -m pip install -r utest/requirements.txt
python3 -m pip install -r atest/requirements-run.txt

python3 src/robot/run.py --version
python3 utest/run.py -v utils
python3 atest/run.py atest/robot/keywords/keyword_recommendations.robot
```

Expected quick check: **53 tests, 53 passed** for the worked example.

### Step 2 — Orient the engineer

Walk through Day 1 reading in order:

1. `docs/onboarding.md` — contribution workflow and checklist
2. `docs/architecture.md` — execution pipeline mental model
3. `docs/module-guide.md` — where to edit for the task type
4. `docs/testing-guide.md` — utest vs atest expectations

Explain the `atest/testdata/` + `atest/robot/` split early.

### Step 3 — Pick a safe first task

Use the task table in `docs/onboarding.md`. Prefer:

| Task type | Where | Risk |
|-----------|-------|------|
| User Guide typo/clarity | `doc/userguide/src/` | Low |
| Standard library docstring | `src/robot/libraries/*.py` | Low |
| Acceptance test for a bug | `atest/testdata/` + `atest/robot/` | Medium |
| Error message improvement | Worked example in `namespace.py` | Medium |

For the **completed demo example**, study (do not re-implement):

- Code: `src/robot/running/namespace.py` → `_raise_no_keyword_found()`
- Testdata: `atest/testdata/keywords/keyword_recommendations.robot`
- Meta-test: `atest/robot/keywords/keyword_recommendations.robot`

### Step 4 — Plan the contribution

Before coding, provide:

1. **Summary** — what changes and why
2. **Relevant architecture** — affected pipeline stage
3. **Files to inspect** — real paths from the repo
4. **Similar examples** — existing patterns to follow
5. **Implementation plan** — smallest reasonable diff
6. **Test plan** — unit and acceptance commands
7. **Risks** — scope, API, backwards compatibility
8. **PM / QA / DevOps impact**
9. **PR checklist** — from `docs/onboarding.md`

### Step 5 — Pre-PR gate

Run the **PR Readiness Review** per `.cursor/rules/pr-readiness.mdc` before suggesting the engineer open a PR.

If the change affects documented behavior, recommend `/update-docs` and a separate doc PR for Maya Chen to review.

---

## Output template

Return to the user:

```markdown
## Onboarding summary

### Environment
- [ ] Clone and deps verified
- [ ] Worked example: 53/53 passed (or note failure)

### Reading path
- [ ] onboarding.md
- [ ] architecture.md
- [ ] module-guide.md
- [ ] testing-guide.md

### Recommended first task
- **Type:** ...
- **Paths:** ...
- **Risk:** Low / Medium / High

### Next steps
1. ...
2. Run tests: ...
3. PR readiness review before opening PR
```

---

## Related commands and rules

- `/first-contribution` — analyze a change and produce a PR-ready plan
- `@repository-conventions` — always-on convention guidance
- `@robot-framework-onboarding` — always-on contribution guidance
- `@pr-readiness` — pre-submit review gate
- `/update-docs` — documentation impact after code changes
- `@living-knowledge` — continuous knowledge factory behavior
