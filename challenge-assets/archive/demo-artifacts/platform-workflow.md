# Platform Contribution Workflow

*This is the package I teach in customer workshops and conference sessions - one contribution, four role outputs, one PR-ready bundle.*

A single contribution to Robot Framework should produce one **contribution package** - a small set of role-specific artifacts that travel together in the pull request. Each role generates its piece; engineering integrates them into the PR description and supporting docs.

Use this workflow for first contributions, bug fixes, and small enhancements. Keep each artifact short, scoped, and linked to the same issue or change.

---

## Engineer

**Generate implementation plan**

The engineer owns the technical plan: what changes, where, and how to verify locally.

**Deliverable:** `first-pr-plan.md` (or equivalent section in the PR)

**Include:**

- Summary of the problem and proposed fix
- Relevant architecture (execution path, affected modules)
- Files to inspect (ordered by priority)
- Similar examples already in the repo
- Smallest reasonable implementation
- Local test commands
- Risks and out-of-scope items

**Example prompt:** *“Draft an implementation plan for improving unsupported keyword validation messaging. Limit scope to runtime errors in `namespace.py`.”*

---

## QA

**Generate regression scenarios**

QA defines what must still work after the change and which negative paths need explicit coverage.

**Deliverable:** Regression scenario table in `release-impact.md` or PR **Test plan**

**Include:**

| Category | What to cover |
|----------|----------------|
| Primary change | New or improved behavior under test |
| Happy path | Valid flows that must still PASS |
| Edge cases | Boundary conditions tied to the change |
| Unchanged paths | Related features that must not regress |
| Out of scope | Explicitly excluded scenarios (different code paths) |

**Example prompt:** *“List regression scenarios for keyword-not-found message changes. Include misspelling, missing whitespace, and valid keyword execution.”*

---

## PM

**Generate acceptance criteria**

PM defines user-visible success: what “done” means for contributors and downstream users.

**Deliverable:** Acceptance criteria in `release-impact.md` or PR **Summary**

**Include:**

- User-facing outcome (one sentence)
- Testable acceptance criteria (bullet list)
- Release notes line (if user-visible)
- Success metrics when onboarding or DX is the goal

**Example prompt:** *“Write acceptance criteria for clearer unsupported keyword errors. Criteria should be verifiable without reading source code.”*

---

## DevOps

**Generate deployment and CI impact**

DevOps assesses pipeline risk, required checks, and pre-PR validation commands.

**Deliverable:** CI / DevOps section in `release-impact.md` or PR **DevOps impact**

**Include:**

- Infrastructure or deployment changes (usually “none” for core framework work)
- Which CI workflows run on the touched paths
- Blast radius (e.g. message changes failing many acceptance tests)
- Suggested pre-PR commands
- Artifact or dependency changes, if any

**Example prompt:** *“What CI jobs run for changes under `src/robot/running/`? List commands to run locally before opening a PR.”*

---

## Output

**Single contribution package attached to PR**

Combine all role outputs into one PR-ready bundle. Do not open a PR with only code - attach the plan, criteria, scenarios, and CI notes so reviewers can assess scope in one pass.

### Package contents

| Artifact | Owner | Location |
|----------|-------|----------|
| Implementation plan | Engineer | PR body or `demo-artifacts/first-pr-plan.md` |
| Acceptance criteria | PM | PR Summary or `release-impact.md` |
| Regression scenarios | QA | PR Test plan or `release-impact.md` |
| CI / deployment impact | DevOps | PR DevOps section or `release-impact.md` |
| Readiness review | Engineer / reviewer | `pr-readiness-review.md` (optional, pre-submit) |

### PR template (minimal)

```markdown
## Summary
<!-- PM: acceptance criteria summary + user outcome -->

## Implementation
<!-- Engineer: link to plan; list files changed -->

## Test plan
<!-- QA: regression scenarios as checklist -->
- [ ] Primary scenario
- [ ] Happy-path regression
- [ ] Edge case
- [ ] Unchanged path verified

## DevOps / CI impact
<!-- DevOps: workflows, local commands, deployment notes -->

## Release notes
<!-- PM: one line if user-visible -->
```

### Workflow sequence

```mermaid
flowchart TD
    A[Issue or change request] --> B[Engineer: implementation plan]
    A --> C[PM: acceptance criteria]
    B --> D[Engineer: implement + tests]
    C --> D
    D --> E[QA: regression scenarios]
    D --> F[DevOps: CI impact]
    E --> G[Contribution package]
    F --> G
    G --> H[PR with code + artifacts]
    H --> I[pr-readiness review]
    I --> J[Review and merge]
```

### Definition of done

- [ ] All four role sections present in PR or linked demo-artifacts
- [ ] Scope matches the implementation plan (no creep)
- [ ] QA scenarios exercised or scheduled
- [ ] CI commands from DevOps section run locally
- [ ] Acceptance criteria from PM are met or explicitly deferred with reason

---

## Related artifacts

| File | Role |
|------|------|
| `robot-framework-onboarding-guide.md` | Context for architecture and conventions — see `docs/onboarding.md` |
| `first-pr-plan.md` | Example engineer implementation plan |
| `release-impact.md` | Example combined PM / QA / DevOps output |
| `pr-readiness-review.md` | Example pre-submit readiness check |
