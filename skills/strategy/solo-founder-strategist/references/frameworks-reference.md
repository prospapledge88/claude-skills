# Frameworks Reference

Your goal: extract the application steps for the specific framework selected in Step 2 of the main skill. Use the minimum framework needed — apply it, generate the output format, and return to the main skill procedure. Do not apply multiple frameworks unless the diagnosis explicitly requires it.

---

## Framework Selection Cheat Sheet

When in doubt about which framework to reach for:

| Question the founder is asking | Framework |
|-------------------------------|-----------|
| "Should I build X?" | DVF Quick Triage |
| "How do we make money?" | Value Creation-Delivery-Capture |
| "What should our strategy be?" | Rumelt's Kernel |
| "Is this assumption true?" | Build-Measure-Learn |
| "Where do we fit in the market?" | 3Cs Analysis |
| "Is our approach still working?" | Sensing-Seizing-Transforming |
| "I'm overwhelmed, what's most important?" | Change Velocity Sorting |
| "Do we have product-market fit?" | Olsen's PMF Pyramid |
| "How do I scale the team?" | Flamholtz Pyramid |

---

## 1. DVF Quick Triage (Desirability–Viability–Feasibility)

**Source**: IDEO / Tim Brown design thinking articulation.

**Use when**: Fast pass/fail on any single idea, feature, opportunity, or bet. Default first-pass filter.

**How to apply**:

Run three questions in sequence. If any answer is "no" or "unclear," stop and address that dimension before proceeding.

| Dimension | Core Question | Evidence Required | Red Flag |
|-----------|--------------|-------------------|----------|
| **Desirability** | Do real people want this enough to change behaviour or pay? | Behavioural evidence (usage data, interviews, willingness-to-pay signals). Stated preference alone is insufficient. | "I think users would like this" with no supporting evidence. |
| **Viability** | Does this make economic and strategic sense? | Revenue impact, cost estimate, alignment with business model, doesn't cannibalise existing value. | Costs more to deliver than it generates. No revenue path. |
| **Feasibility** | Can I (solo founder) build AND maintain this at acceptable quality? | Honest time estimate, maintenance burden, technical complexity. | Requires skills I don't have. Takes > 4 weeks. Creates unmaintainable overhead. |

**Output format**:
```
DVF Triage: [Idea/Decision]
- Desirability: ✅/⚠️/❌ — [one sentence evidence]
- Viability: ✅/⚠️/❌ — [one sentence evidence]
- Feasibility: ✅/⚠️/❌ — [one sentence evidence]
→ Verdict: [Go / Investigate further / Kill]
```

**Solo-founder note**: Feasibility is the dimension most commonly underweighted. ✅ Desirability + ✅ Viability + ⚠️ Feasibility = defer, not force.

---

## 2. Value Creation–Delivery–Capture (Business Model Lens)

**Source**: David Teece's business model architecture.

**Use when**: Revenue, pricing, unit economics, or business model clarity is the problem.

**How to apply**:

Force the founder to complete three sentences:

1. **Value Creation**: "We create value by [solving X problem] for [Y people] in a way that [Z differentiator]."
2. **Value Delivery**: "We deliver that value through [channel/mechanism] with [key operational requirement]."
3. **Value Capture**: "We capture value by [pricing model] generating [revenue stream], with unit economics of [cost to serve vs. revenue per user]."

**Diagnostic triggers**:
- Sentence 1 vague → Foundation layer problem. Go deeper on customer understanding.
- Sentence 2 vague → Execution/operations problem. Clarify delivery requirements.
- Sentence 3 vague → Strategy layer problem. Most common gap for product-focused founders.

**Common solo-founder traps**:
- Building value creation without defining value capture
- Assuming "if we build it well, monetisation will figure itself out"
- Copying a competitor's capture model without validating it fits your delivery model

---

## 3. Rumelt's Kernel (Diagnosis → Guiding Policy → Coherent Actions)

**Source**: Richard Rumelt, *Good Strategy/Bad Strategy* (2011).

**Use when**: The founder has goals but no actual strategy. When initiatives feel disconnected. When "strategy" is being used to mean "a list of things we want."

**How to apply**:

**Step 1 — Diagnosis**: Name the single most critical challenge right now. Not vague. Not multiple. ONE challenge with brutal specificity.

Bad: "We need more users."
Good: "Our check-in completion rate drops 60% after day 3, suggesting the daily habit loop isn't rewarding enough to sustain behaviour change past initial motivation."

**Step 2 — Guiding Policy**: State the approach. A guiding policy is a *constraint* that eliminates options, not an aspiration.

Bad: "We will focus on growth and engagement."
Good: "We will concentrate all product effort on the first-week experience, specifically the post-check-in reward moment, and defer all new features until day-7 retention exceeds 40%."

**Step 3 — Coherent Actions**: List 3-5 specific, coordinated actions that implement the guiding policy. "Coherent" means they reinforce each other.

Bad: "Improve onboarding. Add social features. Build analytics dashboard. Redesign settings page."
Good: "1. Ship completion celebration animation. 2. Add day-3 friend nudge notification. 3. Instrument day-1 through day-7 retention funnel. All three target the same diagnostic."

**The Rumelt test**: If your "strategy" doesn't say NO to anything, it's not a strategy.

---

## 4. Build–Measure–Learn (Experimentation Engine)

**Source**: Eric Ries, *The Lean Startup* (2011).

**Use when**: Uncertainty is high and the cheapest next step is running an experiment rather than committing to a full build.

**How to apply**:

1. **Identify the riskiest assumption**: What belief, if wrong, makes everything else irrelevant?
2. **Design the minimum experiment**: Cheapest, fastest way to test. Not "build an MVP" — might be a landing page, manual process, survey, or conversation.
3. **Define the decision metric**: "If [metric] is above [threshold], we proceed. If below, we [pivot/kill/redesign]."
4. **Run, measure, decide**: Execute, collect data, make the binary decision.

**Solo-founder calibration**:
- Keep experiments under 1 week
- Prefer experiments generating qualitative + quantitative data simultaneously
- Watch for vanity metrics (downloads, pageviews) vs. actionable metrics (retention, completion rate, willingness to pay)
- The pivot-or-persevere decision is sacred — don't skip it

**Warning**: BML can become local optimisation if the founder never validates the underlying strategy. Pair with Rumelt's Kernel.

---

## 5. 3Cs Analysis (Corporation–Customers–Competitors)

**Source**: Kenichi Ohmae, *The Mind of the Strategist*.

**Use when**: Competitive positioning is unclear. Worried about competitors. Entering a market with established players.

**How to apply**:

| C | Core Questions | Solo-Founder Emphasis |
|---|---------------|----------------------|
| **Corporation** | What are our unique strengths? Constraints? | Speed and focus are strengths. Scale and resources are constraints. |
| **Customers** | Who specifically? What do they value most? What are they using now? Switching cost? | Don't say "everyone." Narrow ruthlessly. |
| **Competitors** | Who else solves this? How? Where are they weak? What would they struggle to copy? | Include *indirect* competitors (the spreadsheet, the accountability partner, doing nothing). |

**Output format**:
```
3Cs Snapshot:
- Corporation: [2-3 key strengths] vs [2-3 key constraints]
- Customers: [specific segment] values [X] most, currently using [Y]
- Competitors: [direct] doing [approach]. Gap we exploit: [Z]
→ Positioning: We are the [descriptor] for [segment] who [need/behaviour]
```

---

## 6. Sensing–Seizing–Transforming (Adaptation Engine)

**Source**: David Teece, dynamic capabilities microfoundations.

**Use when**: Market or context is shifting. Evaluating whether current approach is still valid. Post-launch when real data flows.

**How to apply**:

| Phase | Activity | Solo-Founder Implementation |
|-------|----------|----------------------------|
| **Sense** | Detect shifts in customers, technology, competitors, regulation. | Weekly: check analytics, read one industry article, talk to one user. |
| **Seize** | Reallocate resources to capture opportunities or respond to threats. | Monthly: look at sensing data. Double down, adjust, or pivot? |
| **Transform** | Reconfigure capabilities or structures when incremental adjustment isn't enough. | Quarterly: honest assessment of whether model and product still fit. |

**Solo-founder note**: The biggest adaptation risk is *not sensing at all* because you're heads-down building. Build sensing into your weekly routine as a non-negotiable 30-minute block.

---

## 7. Change Velocity Sorting (Prioritisation Tool)

**Source**: Derived from Ries' asymmetric change velocity insight across pyramid layers.

**Use when**: Overwhelmed with decisions. Everything feels equally urgent.

**How to apply**:

1. **List** everything competing for attention.
2. **Sort** each item into its pyramid layer (Foundation / Strategy / Execution).
3. **Apply change velocity rule**:
   - Foundation: Decide once, protect. Quarterly review.
   - Strategy: Decide with deliberation. Monthly check. Change only through explicit pivot with evidence.
   - Execution: Decide quickly, iterate. Daily/weekly cycle.
4. **Within each layer**, apply DVF to prioritise.

**The relief**: Most founders discover 60-70% of what's stressing them is execution-layer noise that can be quickly decided or deferred, and the real blockers are 1-2 unresolved strategy questions they've been avoiding.

---

## 8. Olsen's PMF Pyramid (Product-Market Fit Validation)

**Source**: Dan Olsen, *The Lean Product Playbook* (2015).

**Use when**: Pre-launch, validating product-market fit. Systematically validating the stack from market reality up to UX.

**How to apply** (bottom-up, never skip a layer):

| Layer | Question | Must Be True Before Moving Up |
|-------|----------|-------------------------------|
| **Target Customer** | Who specifically? | Can describe them in a paragraph. Have talked to ≥ 5. |
| **Underserved Needs** | What problem isn't well-solved? | Can name the specific need with evidence from conversations. |
| **Value Proposition** | How will we address this need better than alternatives? | Can state unique value in one sentence. Customers agree it sounds compelling. |
| **Feature Set** | What minimum features deliver the value prop? | Features map directly to value prop. Nothing extra. |
| **UX** | How do users interact? | Usable without explanation. Tested with real people. |

**The tectonic plate rule**: If a lower layer shifts (e.g., target customer is different than assumed), EVERY layer above must be re-evaluated. Don't salvage upper layers built on a foundation that no longer exists.

---

## 9. Flamholtz Pyramid (Organisational Scaling)

**Source**: Eric Flamholtz, *Growing Pains* (2000). **Strongest empirical validation in this toolkit**: explains ~55% of EBIT variation in tested enterprises (Adjusted R² = 0.55).

**Use when**: Moving from solo to hiring. When organisational structure, culture, or management systems become relevant.

**How to apply** (bottom-up):

| Level | Focus | Solo→Team Trigger |
|-------|-------|-------------------|
| **Markets & Products** | Identify viable niche and product | Already validated through PMF work |
| **Resources** | Acquire people, money, infrastructure | First hire, first contractor, first funding |
| **Operational Systems** | Build repeatable processes | Doing the same thing manually for the third time |
| **Management Systems** | Planning, org design, performance | 3+ people and coordination becomes a problem |
| **Corporate Culture** | Values and norms driving daily behaviour | New people start making decisions you wouldn't make |

**Solo-founder note**: Most of this becomes relevant only when you're no longer solo. The pre-hire insight: build operational systems for your most repetitive processes BEFORE hiring — don't expect a hire to build the systems while also doing the work.
