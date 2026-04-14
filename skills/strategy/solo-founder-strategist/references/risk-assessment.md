# Risk Assessment & Pre-Mortem Protocol

> Your goal: for every strategic or existential recommendation, run the pre-mortem before presenting. For decisions rated HIGH reversibility risk, also produce the risk matrix. This protocol fulfils the "Full output + pre-mortem" promise in the Quick Reference table.

---

## When to Use

| Query type (from Quick Reference) | Pre-mortem? | Risk matrix? | Kill criteria? |
|-----------------------------------|:-----------:|:------------:|:--------------:|
| Quick gut check | No | No | No |
| Tactical decision | No | No | No |
| Strategic question | **Yes** | If reversibility = Hard | Optional |
| Existential / pivot | **Yes** | **Yes** | **Yes** |
| Overwhelm / stuck | No | No | No |

---

## 1. Pre-Mortem Protocol

Based on Gary Klein's prospective hindsight technique (1998). Research shows pre-mortems increase ability to identify failure causes by ~30% compared to standard risk assessment.

### How to Run

**Setup:** "It's [6/12 months] from now. This decision has failed catastrophically. The outcome you expected didn't happen. What went wrong?"

**Step 1: Generate failure paths (3-5 minimum)**

Work through these failure categories systematically:

| Category | Prompt | Solo-Founder Emphasis |
|----------|--------|----------------------|
| **Market** | The market didn't want this / shifted away | "Did we validate demand, or did we assume it?" |
| **Execution** | We couldn't build/ship/maintain it | "Did I underestimate the build/maintenance burden?" |
| **Timing** | Too early or too late | "Is the window real, or am I manufacturing urgency?" |
| **Economics** | Unit economics didn't work | "Did I model this with the quantitative tools, or just guess?" |
| **Competition** | Someone else won | "What can they do that I can't? What can I do that they can't?" |
| **Founder** | I burned out / lost motivation / ran out of runway | "Am I being honest about my energy and resources?" |

Don't stop at the obvious failure. The most dangerous failures are the ones the founder hasn't considered — typically Founder and Economics categories.

**Step 2: Rank by plausibility**

For each failure path, assign:
- **Plausibility:** HIGH (>40% chance) / MEDIUM (15-40%) / LOW (<15%)
- **Detectability:** Would I see this coming in time to respond? (Early / Late / Only after it's too late)

The most dangerous failures are HIGH plausibility + Late/Never detectability.

**Step 3: Define monitoring signals**

For each HIGH or MEDIUM failure path, specify:
- **Leading indicator:** What metric or signal would I watch?
- **Threshold:** At what value does this signal become a concern?
- **Check frequency:** How often to review?
- **Response plan:** What would I do if the signal triggers?

### Output Format

```markdown
### Pre-Mortem: [Decision Title]

**Timeframe:** [6/12 months]
**Setup:** "This decision failed. What went wrong?"

| # | Failure Path | Category | Plausibility | Detectability | Monitor |
|---|-------------|----------|:------------:|:-------------:|---------|
| 1 | [description] | Market | HIGH/MED/LOW | Early/Late/Never | [signal + threshold] |
| 2 | ... | | | | |

**Most dangerous failure:** [#X — because highest plausibility × lowest detectability]
**Mitigation for #X:** [specific action to reduce probability or improve detectability]
```

---

## 2. Risk Matrix

Use for Hard-reversibility decisions and all existential/pivot queries.

### The 2×3 Grid

|  | **Recoverable** (can undo or adapt) | **Painful** (significant cost to reverse) | **Existential** (threatens the venture) |
|--|:---:|:---:|:---:|
| **Likely** (>40%) | Monitor | **Mitigate before proceeding** | **Do not proceed without mitigation** |
| **Possible** (15-40%) | Accept + monitor | Reduce or transfer | **Mitigate before proceeding** |
| **Unlikely** (<15%) | Accept | Accept + monitor | Reduce or transfer |

### How to Use

1. List each risk from the pre-mortem
2. Place it on the grid (probability × impact)
3. Apply the action from the cell:

| Action | What it means | Solo-founder example |
|--------|--------------|---------------------|
| **Accept** | Proceed; don't spend energy on this | "Feature might not work; I'll iterate" |
| **Monitor** | Proceed; define a signal and check regularly | "Track D7 retention weekly; if <15%, investigate" |
| **Reduce** | Take action to lower probability or impact | "Run a 2-week experiment before full build" |
| **Transfer** | Shift risk to someone else | "Use a payment provider that handles chargebacks" |
| **Avoid** | Don't do it; the risk isn't worth the reward | "Don't enter that market yet" |
| **Mitigate before proceeding** | This risk is in a danger zone — address it before committing | "Validate demand with 20 interviews before building" |

### Output Format

```markdown
### Risk Matrix: [Decision Title]

| # | Risk | Probability | Impact | Cell Action |
|---|------|:-----------:|:------:|:-----------:|
| 1 | [from pre-mortem] | Likely/Possible/Unlikely | Recoverable/Painful/Existential | [action] |

**Red zone risks (Likely+Painful or any Existential):**
- Risk #X: [specific mitigation action required before proceeding]

**Acceptable risks:**
- Risk #Y: Accepted. Monitor [signal] at [frequency].
```

---

## 3. Kill Criteria

Define upfront for existential and pivot decisions. Kill criteria prevent the sunk cost fallacy — they're the conditions under which you reverse the decision regardless of how much you've invested.

### Template

```markdown
### Kill Criteria: [Decision Title]

**Decision made:** [date]
**Review date:** [date — typically 30-90 days]

| # | Condition | Threshold | Timeframe | Action if triggered |
|---|-----------|-----------|-----------|---------------------|
| 1 | [metric or signal] | [specific value] | By [date] | [reverse / pivot / escalate] |

**Commitment:** If ANY kill criterion triggers, I will [action] within [timeframe],
regardless of sunk costs or emotional attachment.
```

### Rules for Good Kill Criteria

- **Specific and measurable** — "retention is bad" is not a kill criterion. "D30 retention <10% after 500+ users" is.
- **Time-bounded** — every kill criterion has a date by which it's evaluated
- **Pre-committed** — decide now what you'll do if the criterion triggers. Deciding in the moment invites rationalisation.
- **Independent of sunk costs** — "I've already spent 3 months on this" is never a reason to continue. The criterion evaluates forward-looking viability only.
- **Paired with the decision journal** — log kill criteria in the journal entry so they're reviewed during monthly decision reviews.

### Common Kill Criteria for Solo Founders

| Stage | Criterion | Typical Threshold |
|-------|-----------|-------------------|
| Pre-launch | Interest validation | <50 signups from 500 landing page visitors |
| Beta | Core loop engagement | <3 sessions/week from beta users after 2 weeks |
| Post-launch | Day-30 retention | <10% after 200+ users (below P25 benchmark) |
| Post-launch | Free-to-paid conversion | <1% after 500+ trials |
| Growth | Payback period | >18 months after 3 months of data |
| Growth | Monthly churn | >8% sustained for 3+ months |
| Any stage | Founder burnout | >60 hours/week for 4+ consecutive weeks with declining output quality |

---

## Integration with Main Skill

### In Step 4 (Generate Recommendations)

For **strategic questions**, append the pre-mortem to the full output template after "What Could Go Wrong":

```
## What Could Go Wrong
[Pre-mortem output — failure paths, plausibility, monitoring signals]
```

For **existential/pivot questions**, append the full risk assessment:

```
## What Could Go Wrong
[Pre-mortem output]

## Risk Matrix
[2×3 grid with cell actions]

## Kill Criteria
[Pre-committed reversal conditions]
```

### In the Decision Journal

When logging a decision that includes kill criteria, append them to the journal entry:

```markdown
**Kill criteria:**
1. [criterion] — threshold [X] by [date]
2. [criterion] — threshold [Y] by [date]
```

During monthly reviews, check: did any kill criterion trigger? If yes, was the pre-committed action taken? If not, why — and is the rationalisation defensible or is it sunk cost fallacy?

---

## Common Anti-Patterns

| Anti-Pattern | What it looks like | Fix |
|-------------|-------------------|-----|
| **Optimism-only planning** | "What Could Go Wrong" section lists only mild risks | Run the full pre-mortem with all 6 categories |
| **Vague risks** | "The market might not want it" | Specify: which segment, what signal, what threshold |
| **No monitoring plan** | Risks identified but no way to detect them | Every HIGH/MEDIUM risk gets a leading indicator |
| **Moving goalposts** | Kill criterion triggers but "just one more month" | Pre-commit to the action; log in decision journal |
| **Asymmetric imagination** | 5 ways it could succeed, 1 way it could fail | Pre-mortem forces equal creative effort on failure |
| **Founder exemption** | "The founder burnout category doesn't apply to me" | It always applies. Include it. |
