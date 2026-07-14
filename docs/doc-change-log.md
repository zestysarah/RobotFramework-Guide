# Documentation Change Log

**Purpose:** Audit trail for living engineering docs (`docs/`, not `doc/userguide/`).

**Reviewer:** Maya Chen (Phase 1 human reviewer)

**Process:** Doc updates require a **separate PR** (or clearly separated commits) reviewed by Maya Chen before merge. Use `/update-docs` to generate proposals.

---

## Format

Each entry:

```markdown
### YYYY-MM-DD — <short title>
- **Trigger PR:** #<code-pr-number> or branch `<name>`
- **Doc PR:** #<doc-pr-number>
- **Changed files:** `docs/...`
- **Code paths affected:** `src/robot/...`
- **Reviewer:** Maya Chen (Phase 1 human reviewer)
- **Summary:** One sentence in plain language.
```

---

## Entries

### 2026-07-14 — CKF: sync living docs after namespace.py import-hint (PR #6)
- **Trigger PR:** #5 (Jordan Lee — first code ship / `src/robot/running/namespace.py`)
- **Doc PR:** #6 (pending Maya Chen approval)
- **Changed files:** `docs/ckf-pr6-namespace-import-hint-review.md`, `docs/onboarding.md`, `docs/architecture.md`, `docs/doc-change-log.md`
- **Code paths affected:** `src/robot/running/namespace.py`, `atest/testdata/keywords/keyword_recommendations.robot`
- **Reviewer:** Maya Chen (Phase 1 human reviewer)
- **Summary:** Continuous Knowledge Factory follow-up — Jordan’s import-hint made “error ends at the base sentence” stale; added CKF review package, onboarding handoff (PR #5 → `/update-docs` → PR #6), and corrected the old “23 testdata cases” note to match testing-guide blast radius (~130 no-recommendation expectations).

### 2026-07-14 — PR readiness template for first contributors
- **Trigger PR:** `/first-contribution` request (docs-only)
- **Doc PR:** #5
- **Changed files:** `docs/pr-readiness-template.md`, `docs/onboarding.md`, `docs/doc-change-log.md`
- **Code paths affected:** (none)
- **Reviewer:** Maya Chen (Phase 1 human reviewer)
- **Summary:** Reworked the PR readiness template as Jordan Lee’s filled first **code ship** through the full SDLC (intake → running-phase `namespace.py` import hint → atest → CI → Maya Chen docs), with a blank reuse section for the next contributor.

### 2026-07-12 — Pre-flight checklist command fixes
- **Trigger PR:** `demo/acme-continuous-knowledge-factory`
- **Doc PR:** (pending)
- **Changed files:** `docs/acme-demo-prep-checklist.md`, `docs/acme-demo-10min-reel.md`
- **Code paths affected:** (none)
- **Reviewer:** Maya Chen (Phase 1 human reviewer)
- **Summary:** Corrected pre-flight git diff to use feature-commit parent (`99d5b8a41..a774a9cf0`), added shallow-clone fetch step, explicit dependency install, smoke-test exit-code note, and troubleshooting table.

### 2026-07-12 — Acme continuous knowledge factory workflow
- **Trigger PR:** `demo/acme-continuous-knowledge-factory`
- **Doc PR:** same branch (demo)
- **Changed files:** `.cursor/rules/repository-conventions.mdc`, `.cursor/rules/living-knowledge.mdc`, `.cursor/commands/first-contribution.md`, `.cursor/commands/onboarding.md`, `.cursor/commands/update-docs.md`, `docs/onboarding.md`, `docs/architecture.md`, `docs/module-guide.md`, `docs/testing-guide.md`, `docs/doc-change-log.md`, `README.md`, `.github/workflows/acme-onboarding-validation.yml`
- **Code paths affected:** N/A — demo workflow packaging
- **Reviewer:** Maya Chen (Phase 1 human reviewer)
- **Summary:** Added spec-named Cursor rules and `/first-contribution` command, Acme onboarding validation workflow, Maya Chen as Phase 1 reviewer, and fixed clone URLs to zestysarah.

### 2026-07-10 — Anonymize demo personas and add /onboarding command
- **Trigger PR:** local commit on `main` (demo prototype)
- **Doc PR:** same branch (demo prototype)
- **Changed files:** `README.md`, `docs/onboarding.md`, `docs/doc-change-log.md`, `.cursor/commands/onboarding.md`, `.cursor/commands/update-docs.md`, `.cursor/rules/living-docs.mdc`
- **Code paths affected:** N/A — demo presentation cleanup
- **Reviewer:** Maya Chen (Phase 1 human reviewer)
- **Summary:** Replaced named demo personas with generic roles, anonymized clone URLs, and added `/onboarding` slash command aligned with README.

### 2026-07-09 — Keyword-not-found import-hint suffix
- **Trigger PR:** local commit on `main` (demo prototype)
- **Doc PR:** same branch (demo prototype — separate doc PR in production workflow)
- **Changed files:** `docs/architecture.md`, `docs/module-guide.md`, `docs/onboarding.md`, `docs/testing-guide.md`, `docs/doc-change-log.md`
- **Code paths affected:** `src/robot/running/namespace.py`, `atest/testdata/keywords/keyword_recommendations.robot`
- **Reviewer:** Maya Chen (Phase 1 human reviewer)
- **Summary:** Documented that generic keyword-not-found errors (no "Did you mean" match) now append import-hint guidance; acceptance expectations updated for no-recommendation cases across `atest/testdata/` (~130 expectations per `testing-guide.md`; keyword_recommendations suite remains 53/53). Corrected from an earlier “23 cases” note in Continuous Knowledge Factory PR #6.

### 2026-07-09 — Initial living docs system
- **Trigger PR:** N/A (bootstrap)
- **Doc PR:** local commit on `main` (demo prototype)
- **Changed files:** `docs/onboarding.md`, `docs/architecture.md`, `docs/module-guide.md`, `docs/testing-guide.md`, `docs/doc-change-log.md`, `.cursor/rules/living-docs.mdc`, `.cursor/commands/update-docs.md`
- **Code paths affected:** N/A — bootstrap of living documentation layer
- **Reviewer:** Maya Chen (Phase 1 human reviewer)
- **Summary:** Introduced living documentation layer extending Cursor onboarding rules and demo-artifacts; codified keyword-not-found worked example from `namespace.py` demo.

---

## Rules

1. **No silent doc edits** in code-only PRs when behavior or conventions change.
2. **Plain language** summaries — readable by PM/QA, not just engineers.
3. **Link both PRs** — code change and doc change.
4. If doc update is **not needed**, note why in the code PR (e.g. "internal refactor, no convention change").
