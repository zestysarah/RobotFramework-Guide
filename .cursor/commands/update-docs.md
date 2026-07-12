# Update Documentation

Analyze code changes, determine impacted living documentation, draft updates, and produce a PR-ready summary for human review.

**Phase 1 human reviewer:** Maya Chen — all doc PRs require her approval before merge.

**Extends (does not replace):** `.cursor/rules/living-knowledge.mdc`, `.cursor/rules/repository-conventions.mdc`, `.cursor/rules/robot-framework-onboarding.mdc`, `.cursor/rules/pr-readiness.mdc`, and `docs/`.

---

## Instructions

You are updating **living engineering docs** in `docs/`. Follow `.cursor/rules/living-knowledge.mdc`.

### Step 1 — Gather changed files

Determine the change set using one of:
- User-provided file list or PR diff
- `git diff --name-only main...HEAD` (or current branch base)
- Staged/unstaged changes if working locally

List every changed path.

### Step 2 — Map to impacted documentation

Use this impact table:

| Changed path pattern | Docs to review |
|---------------------|----------------|
| `src/robot/run.py`, `rebot.py`, `libdoc.py` | `architecture.md`, `module-guide.md` |
| `src/robot/parsing/**` | `architecture.md`, `module-guide.md` |
| `src/robot/running/**` | `architecture.md`, `module-guide.md`, `testing-guide.md` |
| `src/robot/running/namespace.py` | Above + `onboarding.md` worked example |
| `src/robot/variables/**` | `module-guide.md`, `testing-guide.md` |
| `src/robot/libraries/**` | `module-guide.md`, `onboarding.md` |
| `src/robot/api/**` | `architecture.md`, `module-guide.md` (breaking change flag) |
| `src/robot/output/**`, `result/**`, `reporting/**` | `architecture.md`, `module-guide.md` |
| `src/robot/libdocpkg/**`, `src/web/**` | `module-guide.md`, `testing-guide.md` |
| `src/robot/utils/**` | `module-guide.md` |
| `atest/testdata/**`, `atest/robot/**` | `testing-guide.md` |
| `utest/**` | `testing-guide.md` |
| `.github/workflows/**` | `testing-guide.md`, `onboarding.md` |
| `.cursor/rules/**` | `onboarding.md`, `doc-change-log.md` |
| `docs/**` | `doc-change-log.md` only |

For each impacted doc, read the current file and identify **specific sections** needing update.

### Step 3 — Decide update vs skip

For each impacted doc, choose:
- **UPDATE** — content is stale or missing relative to code change
- **SKIP** — change is internal/no convention impact (document reason)
- **NOTE** — official User Guide (`doc/userguide/`) may need separate upstream PR; link only from `onboarding.md`

### Step 4 — Draft documentation changes

Rules:
- Use **repository context only** — real paths, modules, test files
- **Plain language** — explain impact for new engineers
- **Minimal diff** — edit only affected sections
- Update **onboarding examples** when the worked example or test commands change
- Add entry to `docs/doc-change-log.md`
- Do **not** replace Cursor rules; cross-link `docs/` instead

### Step 5 — Present reviewable output

Return to the user:

1. **Impact analysis table** (changed files → doc sections)
2. **Proposed diffs** (or full updated sections) for each doc
3. **PR-ready documentation summary** (use template from `living-knowledge.mdc`)
4. **Review package** — full summary using template from `living-knowledge.mdc`
5. **Recommended reviewer:** Maya Chen (Phase 1 human reviewer)
6. **Explicit ask:** "Approve these doc changes to commit/open doc PR?"

**Do not commit or merge without human approval.**

---

## PR-ready summary template

```markdown
## Documentation update summary

### Trigger
- Branch: ...
- Changed files:
  - ...

### Impact analysis
| Changed file | Impacted docs | Action |
|--------------|---------------|--------|
| ... | docs/testing-guide.md | UPDATE |

### Changes (plain language)
- ...

### Files modified
- docs/...
- docs/doc-change-log.md (new entry)

### Reviewer
**Maya Chen** (Phase 1 human reviewer)

### Human approval
**Required:** Yes — do not commit or merge without Maya Chen's approval

### Checklist
- [ ] Onboarding examples updated (if applicable)
- [ ] Test commands verified against repo
- [ ] No content duplicated from doc/userguide/
- [ ] doc-change-log.md entry added
- [ ] Human approval received
```

---

## Example: keyword-not-found message change

**Changed:** `src/robot/running/namespace.py`, `atest/testdata/keywords/keyword_recommendations.robot`

**Impact:**
| File | Action |
|------|--------|
| `docs/onboarding.md` | VERIFY worked example paths still accurate |
| `docs/module-guide.md` | UPDATE `namespace.py` snippet if message text changed |
| `docs/testing-guide.md` | UPDATE expected FAIL text + test count |
| `docs/architecture.md` | SKIP unless lookup flow changed |
| `docs/doc-change-log.md` | ADD entry |

**Plain language summary:** "Updated onboarding/testing docs to reflect new guidance appended to generic keyword-not-found errors. Acceptance suite still passes 53/53."

---

## Related commands and rules

- `/onboarding` — guided path from clone to first PR
- `/first-contribution` — analyze a change and produce a PR-ready plan
- `@living-knowledge` — continuous knowledge factory behavior
- `@repository-conventions` — convention guidance during coding
- `@robot-framework-onboarding` — contribution guidance during coding
- `@pr-readiness` — before code PR submission
