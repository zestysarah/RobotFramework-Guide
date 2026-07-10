# Acme - Renewal Defense Pack (Commercial Appendix)

> **Fictional scenario artifact.** Acme, stakeholder names, seat counts, and dollar figures are mock data for a Solutions Architect demonstration — not a real customer account.

**Prepared by:** Sarah Bailey, Solutions Architect | **Account:** Acme (fictional) | **Renewal:** ~90 days (scenario)  
**Operational plan:** [`acme-engagement-plan.md`](acme-engagement-plan.md) (canonical)

---

## The renewal question

When I reviewed the scenario, I immediately saw a pattern I've encountered before: new engineers take roughly six weeks to make a meaningful contribution, Maya has become the onboarding system, Ravi wants onboarding gains tied to delivery outcomes, and Priya is asking:

> What's actually moving our new-hire ramp curve?

To prove value for the renewal, I would capture before-and-after evidence tied to time-to-first-meaningful-PR, PR review cycles and rework, and senior engineer coaching time.

These metrics connect onboarding improvements to delivery outcomes, engineering capacity, and ultimately the renewal conversation.

Acme bought Cursor to make engineers productive. Today, **744 provisioned seats are weekly inactive** while platform onboarding still runs on **42-day ramps and senior engineers' spare attention.**

Renewal will ask one thing: *did this investment improve how Acme moves work through the software factory - or did we pay for shelfware?*

---

## Before-and-After Evidence

| Evidence Area | What We Capture | Why It Defends Renewal |
| ------------- | --------------- | ---------------------- |
| Time-to-first-meaningful-PR | Same first-SDK-PR cohort before and after the pilot | Shows new engineers become productive faster |
| PR review cycles and rework | Review rounds, rejection reasons, and readiness-review output | Shows speed does not come at the expense of quality |
| Senior engineer coaching time | Coaching time, interrupt volume, and preventable review comments | Shows staff-engineer time is recovered |

**Core renewal message:** Cursor is improving Acme's onboarding, delivery outcomes, and engineering capacity - not simply generating code faster.

---

| Cost of inaction | Annual impact |
|------------------|---------------|
| Shelfware (744 inactive × $480/seat) | ~$357K wasted |
| Ramp delay (50 hires × 4 wks × $6,730/wk) | ~$1.35M capacity |
| Senior coaching tax (baseline sample) | ~$268K/yr |
| **Cursor investment under review** | **$576K** (1,200 × $480) |

**Renewal math:** Retaining flat seats costs $576K; downsizing to active users saves $357K but **forfeits** capacity recovery worth >$1.3M/yr and abandons champions mid-rollout.

The live story: $576K spend is defensible when the engagement proves a path to recover >$1.3M/yr in ramp capacity and reduce senior coaching tax.

---

## Proof scorecard

| Outcome | Baseline | Day 30 pilot | Renewal (day 90) |
|---------|----------|--------------|------------------|
| Time to first meaningful PR | 42 days median | 14 days | 14 days on 3 squads |
| PR rework rate | 3.5 rounds median | 2 or fewer | 2 or fewer sustained |
| Senior coaching hrs / first PR | 11.2 hrs | 40% reduction | Sustained + blind comment review |
| Account activation | 38% WAU | 45% | 60% at renewal |
| Executive sponsor + expansion plan | None | Priya + signed plan | Guild standard on platform repos |

**Supporting signals:** CI first-push pass rate · Pilot squad WAU 80% · Contribution package on 100% of pilot PRs.

**Quality bar:** Traceable sources · Same cohort definition · Customer-owned repos · No n=1 overclaim in exec slides.

**Validation:** Targets are validated with David, Maya, and Priya during the engagement.

## Three metrics I anchor the renewal on

The assignment asks for three of five metrics. I lead with these three because they tie the onboarding wedge directly to capacity, quality, and staff leverage:

| Chosen metric | Why this is one of the three | Evidence captured |
|---------------|------------------------------|-------------------|
| **Time-to-first-meaningful-PR** | This is Acme's stated pain: six weeks before new engineers contribute to the internal library. It turns onboarding improvement into hiring ROI. | VCS timestamps for first internal SDK PR cohort; same definition before and after pilot. |
| **PR-rejection / rework rate during ramp** | Speed without quality will lose Nina and Marcus. Review rounds show whether the workflow creates cleaner first PRs, not just faster drafts. | GitHub review cycles, rejection reasons, readiness-review output attached to pilot PRs. |
| **Senior-engineer interrupt volume during ramp** | Maya's time is the hidden tax. Reducing preventable coaching proves Cursor is freeing staff engineers, not adding another process. | Calendar tags, `first-pr` help threads, blind PR-comment classification for preventable vs. substantive guidance. |

I track **weekly active / provisioned seats** and **design-to-deploy cycle time** as supporting renewal signals. They matter for scale, but they are not the primary proof of Acme's wedge. The first proof must answer: *are new engineers productive faster, with cleaner PRs, and less staff interruption?*

**Champion quote capture:** Maya validates whether rules reflect real SDK standards; David validates capacity impact; Priya validates whether the readout answers "what is moving our new-hire ramp curve?"

---

# Renewal Recommendation

| Option | Structure | When to use |
|--------|-----------|-------------|
| **Primary** | Renew **1,200 seats flat** + 90-day expansion (2 squads) + pre-negotiated **+150 seat true-up** | Pilot meets Goal 2 exit criteria |
| **Expand** | **24-month commit**, 1,350 seats, 8% discount | Priya adopts guild standard by day 90 |
| **Fallback** | Flat 1,200 + **60-day continuation** to complete Acme SDK proof | Goal 2 slips; challenge reference complete |
| **Avoid** | True-down to 456 active seats | Only if InfoSec blocks agent account-wide |

**Economic buyer:** Priya Nair (DevEx narrative) · **Procurement / Finance:** renewal desk owner to confirm with ADM · **Technical validation:** Maya Chen

---

# Competitive & Status-Quo Defense

**Customer question:** *"Can we get the same outcome cheaper - without renewing Cursor at scale?"*

| Alternative | Customer outcome delivered | What Acme still loses | Evidence |
|-------------|---------------------------|----------------------|----------|
| **Confluence + PR templates** | Clearer review expectations | Six-week ramp unchanged; standards drift after wiki updates | ~30–40% review improvement (industry bench); no ramp proof |
| **GitHub Copilot** | Faster line completion | First-PR ramp and review load unchanged | Acme Copilot pilot: no first-PR metric movement |
| **Codex or Claude Code point usage** | Strong task-level assistance for individual engineers | Fragmented workflows; no shared contribution standard; weak ADM evidence across PM, QA, and DevOps | Scenario Pack: finance is comparing tools line-by-line; defense must show workflow outcomes, not model preference |
| **Buddy program only** | Tribal knowledge transfer | Does not scale; burns Maya | Baseline: 11.2 coaching hrs/PR |
| **Contribution Accelerator + Cursor** | Ramp compression + review quality + standards that persist in-repo | Requires workflow depth | Pilot measures same cohort, same metrics |

**Renewal talk track (what I actually say in the room):**

*"We're not re-buying autocomplete. Acme already has Copilot for line speed - it didn't move first-PR ramp. The question is whether we scale a contribution system your guild co-authored - standards in the repo, measurable ramp compression - or keep paying for 744 seats that never touch it while new hires still wait six weeks. That's a capacity decision, not a tooling decision."*

---

# Evidence Collection (summary)

Maps to the 3 Goals in 30 Days motion in [`acme-engagement-plan.md`](acme-engagement-plan.md).

| Goal | Days | What we prove |
|------|------|---------------|
| **1 - Baseline** | 1–10 | Cost of current onboarding (time, review, coaching) |
| **2 - Co-Build** | 11–25 | Intervention works on Acme SDK - not just reference repo |
| **3 - Prove** (+ extension) | 26–90 | Scale to 3 squads; procurement-ready scorecard; renewal decision |

**Workflow proof (candidate execution):** [`workflow-execution-proof.md`](workflow-execution-proof.md)

---

# Renewal Narrative (one paragraph)

Acme bought Cursor to make engineers productive. Today, **744 provisioned seats are weekly inactive** while platform onboarding still runs on **42-day ramps and senior engineers' spare attention.** Platform Contribution Accelerator gives Acme a repeatable first-PR path with before-and-after evidence tied to onboarding velocity, review-cycle reduction, engineering capacity gains, and adoption. Renewal is the decision to scale a workflow that improves the path from planning through deployment - not simply code generation - or shrink licenses and accept shelfware and six-week ramps as permanent.

---

# Procurement & Objections

Use these as the top objections to answer live.

| Objection | Response (outcome-first) |
|-----------|--------------------------|
| "Utilization is only 38%" | Utilization is the **problem** the 90-day plan fixes; downsizing encodes failure |
| "Copilot is cheaper" | Copilot did not move first-PR ramp at Acme - different customer outcome |
| "Security on private code" | Pilot scoped; MSA/DPA; InfoSec sign-off day 7 - does not block ROI proof |
| "Pilot is only 6 people" | Directional proof + expansion plan; account metrics tracked separately |
| "Discount or we walk" | Lead with $1.35M ramp cost vs. $576K tool; discount last lever |

---

# Risks (commercial lens)

| Risk | Mitigation |
|------|------------|
| Price-only negotiation | Executive brief + FP&A appendix before Marcus engages |
| Pilot ≠ account-wide | Separate slide tracks; 90-day expansion metrics committed |
| InfoSec block | RF reference path + 60-day continuation renewal |
| Champion loss | Train-the-trainer recording; second-line champion by day 20 |
| Overclaim RF → Acme | Two-phase deck; Maya labels production proof separately |

**Fallback renewal case:** Baseline cost doc + RF contribution package + honest pilot status + 60-day continuation - **never** inflate numbers.

---

# Renewal Checklist

Organized by goal phase.

**Goal 1 complete**
- [ ] Baseline scorecard agreed by David + Maya

**Goal 2 complete**
- [ ] Pilot PR with contribution package; Goal 2 exit criteria met

**Goal 3 complete**
- [ ] Priya readout sent with problem, pilot delta, capacity recovered, and renewal ask (day 28)
- [ ] Priya named sponsor; expansion plan signed
- [ ] Champion-led sessions ≥ 2 without SA
- [ ] AE dry run complete (day 25) per [`leadership-asks.md`](leadership-asks.md)

**Goal 3 extension (renewal)**
- [ ] Top procurement objections dry-run with AE by day 75
- [ ] Account WAU plan: 45% (D30) → 55% (D60) → 60% (renewal)

---

*Commercial appendix only - do not duplicate operational content from the engagement plan.*
