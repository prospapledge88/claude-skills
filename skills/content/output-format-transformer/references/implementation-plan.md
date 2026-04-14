# Format: Implementation Plan

> Your goal: transform synthesis findings into an actionable execution sequence. The plan should let someone start working immediately with clear first steps, understood dependencies, and defined exit conditions. Extract steps, dependencies, and success metrics from the findings — do not invent implementation details not grounded in the research.

## Template Structure

### Required Sections (in order)

#### 1. Plan Overview

- **Objective:** One sentence stating what this plan achieves (from synthesis core recommendation)
- **Scope:** What's included and excluded (from synthesis boundaries)
- **Prerequisites:** What must be true before starting (from synthesis assumptions and dependencies)
- **Timeline signal:** Not a hard deadline, but a complexity indicator — "This is a [single session / multi-day / multi-week] effort because [reason from synthesis]"

#### 2. Minimum Viable First Step

The single most important section. Identify the smallest action that:
- Validates the core assumption from the synthesis
- Produces a tangible, evaluable output
- Can be completed in one focused work session
- Is reversible if the assumption proves wrong

Derive from: the synthesis's highest-confidence recommendation with the lowest implementation cost. This is where the plan starts — everything else follows.

#### 3. Dependency-Ordered Steps

Sequence all implementation steps so that each step's prerequisites are met by prior steps. For each step:

- **Step number and name**
- **What:** Concrete action (not vague direction)
- **Why:** Which synthesis finding supports this step
- **Depends on:** Which prior steps must be complete
- **Produces:** Tangible output or state change
- **Reversibility:** Reversible (can undo) / Partially reversible / Irreversible
- **Effort signal:** Light (< 1 hour) / Medium (hours) / Heavy (days+)

Group steps into phases where natural breakpoints exist. Each phase should produce a usable intermediate state — don't create phases where stopping mid-phase leaves things broken.

#### 4. Reversible vs Irreversible Decisions

Explicitly flag every decision point where:

- **Reversible:** "Try this; if it doesn't work, revert with [specific rollback action]." Bias toward acting quickly on these.
- **Irreversible (or expensive to reverse):** "This commits you to X. Before proceeding, verify [specific conditions from synthesis]." Bias toward gathering more information on these.

Derive from: synthesis's identified risks, trade-offs, and points-of-no-return. If the synthesis flagged something as risky or uncertain, the implementation plan should mark the corresponding step as requiring extra validation before proceeding.

#### 5. Kill Criteria

Conditions under which the plan should be abandoned or significantly revised. Define:

- **Hard kills:** "If [condition], stop entirely because [reason from synthesis]" — for conditions that invalidate the core premise
- **Pivot triggers:** "If [condition], switch to [alternative approach] because [synthesis finding]" — for conditions that suggest a different path is better
- **Reassessment triggers:** "If [condition], pause and re-evaluate before continuing" — for ambiguous signals

Derive from: synthesis's risk factors, low-confidence findings, noted assumptions, and identified failure modes.

#### 6. Success Metrics

How to know the plan is working. For each phase or major step:

- **Leading indicator:** Observable signal that progress is on track (measurable before the step completes)
- **Lagging indicator:** Evidence that the step achieved its goal (measurable after completion)
- **Target:** Specific threshold from synthesis findings where available; qualitative description where not

Derive from: synthesis's success criteria, evaluation dimensions, and recommended measurements.

#### 7. Risk Register (if synthesis identified significant risks)

| Risk | Likelihood | Impact | Mitigation | Source |
|------|-----------|--------|------------|--------|

Derive from: synthesis's noted risks, conflicting findings, and low-confidence areas. Likelihood and impact should reflect the synthesis's confidence levels, not general intuition.

## Structural Checklist

Run every item before presenting the implementation plan:

- [ ] Plan overview: objective, scope, prerequisites, and timeline signal present
- [ ] Minimum viable first step identified and justified from highest-confidence finding
- [ ] First step is reversible and completable in one focused session
- [ ] All steps are dependency-ordered (no step requires an incomplete prior step)
- [ ] Each step has: what, why (synthesis finding), depends-on, produces, reversibility, effort
- [ ] Steps grouped into phases with usable intermediate states
- [ ] Reversible vs irreversible decisions explicitly flagged
- [ ] Irreversible decisions include specific pre-conditions to verify
- [ ] Kill criteria defined: hard kills, pivot triggers, reassessment triggers
- [ ] Kill criteria derived from synthesis risk factors (not generic)
- [ ] Success metrics: leading and lagging indicators for each phase
- [ ] Metrics have specific targets where the synthesis provides them
- [ ] All steps, decisions, and metrics traceable to synthesis findings
- [ ] No implementation details invented beyond what the synthesis supports

## Common Pitfalls

- Starting with a complex step instead of the minimum viable first action
- Steps ordered by topic rather than by dependency (creating impossible sequences)
- Marking everything as "important" instead of distinguishing reversible from irreversible decisions
- Kill criteria that are too vague to act on ("if things aren't working" — what specifically?)
- Success metrics borrowed from general best practice rather than derived from the synthesis's specific evaluation criteria
- Missing the "why" link from steps to synthesis findings — makes the plan look authoritative but ungrounded

## Template Validation

This template is inferred from implementation planning best practices, not from a specific authoritative source.

**First-use calibration:** When producing the first Implementation Plan transformation, ask: "Does this structure match how you typically build implementation plans? In particular — do you always want the risk register, or only when the synthesis flags significant risks?"

**Key structural choices that may vary by user preference:**
- Minimum viable first step: template foregrounds this — user may prefer jumping straight to the full dependency-ordered sequence
- Reversibility flags: template marks every step — user may only want these on irreversible decisions
- Kill criteria granularity: template separates hard kills / pivot triggers / reassessment — user may prefer a simpler pass/fail
- Effort signals: template uses Light/Medium/Heavy — user may prefer time estimates or story points
