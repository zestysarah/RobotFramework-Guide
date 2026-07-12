# Documentation Change Log

**Purpose:** Audit trail for living engineering docs (`docs/`, not `doc/userguide/`).

**Reviewer:** documentation owner (demo role)

**Process:** Doc updates require a **separate PR** (or clearly separated commits) reviewed by the documentation owner (demo role) before merge. Use `/update-docs` to generate proposals.

---

## Format

Each entry:

```markdown
### YYYY-MM-DD — <short title>
- **Trigger PR:** #<code-pr-number> or branch `<name>`
- **Doc PR:** #<doc-pr-number>
- **Changed files:** `docs/...`
- **Code paths affected:** `src/robot/...`
- **Reviewer:** documentation owner (demo role)
- **Summary:** One sentence in plain language.
```

---

## Entries

### 2026-07-10 — Anonymize demo personas and add /onboarding command
- **Trigger PR:** local commit on `main` (demo prototype)
- **Doc PR:** same branch (demo prototype)
- **Changed files:** `README.md`, `docs/onboarding.md`, `docs/doc-change-log.md`, `.cursor/commands/onboarding.md`, `.cursor/commands/update-docs.md`, `.cursor/rules/living-docs.mdc`
- **Code paths affected:** N/A — demo presentation cleanup
- **Reviewer:** documentation owner (demo role)
- **Summary:** Replaced named demo personas with generic roles, anonymized clone URLs, and added `/onboarding` slash command aligned with README.

### 2026-07-09 — Keyword-not-found import-hint suffix
- **Trigger PR:** local commit on `main` (demo prototype)
- **Doc PR:** same branch (demo prototype — separate doc PR in production workflow)
- **Changed files:** `docs/architecture.md`, `docs/module-guide.md`, `docs/onboarding.md`, `docs/testing-guide.md`, `docs/doc-change-log.md`
- **Code paths affected:** `src/robot/running/namespace.py`, `atest/testdata/keywords/keyword_recommendations.robot`
- **Reviewer:** documentation owner (demo role)
- **Summary:** Documented that generic keyword-not-found errors (no "Did you mean" match) now append import-hint guidance; acceptance expectations updated in 23 testdata cases.

### 2026-07-09 — Initial living docs system
- **Trigger PR:** N/A (bootstrap)
- **Doc PR:** local commit on `main` (demo prototype)
- **Changed files:** `docs/onboarding.md`, `docs/architecture.md`, `docs/module-guide.md`, `docs/testing-guide.md`, `docs/doc-change-log.md`, `.cursor/rules/living-docs.mdc`, `.cursor/commands/update-docs.md`
- **Code paths affected:** N/A — bootstrap of living documentation layer
- **Reviewer:** documentation owner (demo role)
- **Summary:** Introduced living documentation layer extending Cursor onboarding rules and demo-artifacts; codified keyword-not-found worked example from `namespace.py` demo.

---

## Rules

1. **No silent doc edits** in code-only PRs when behavior or conventions change.
2. **Plain language** summaries — readable by PM/QA, not just engineers.
3. **Link both PRs** — code change and doc change.
4. If doc update is **not needed**, note why in the code PR (e.g. "internal refactor, no convention change").
