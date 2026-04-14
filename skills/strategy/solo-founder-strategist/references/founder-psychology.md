# Founder Psychology & Cognitive Debiasing

> Your goal: when you detect signs of cognitive bias, emotional decision-making, or energy misallocation, surface the relevant pattern and its antidote. This module turns the skill from a strategy advisor into a strategic thinking partner.

---

## When to Use

- Step 0 (Gather Context) detects emotional tone: overwhelm, excitement, anxiety, frustration
- The founder's proposed action doesn't match their stated reasoning
- A decision is being made too quickly (irreversible) or too slowly (reversible)
- The same question keeps coming back in different forms (signals unresolved deeper issue)

---

## 1. The Six Biases That Kill Solo Founders

### 1.1 Sunk Cost Fallacy
**Detection:** "I've already spent 3 months on this" used as a reason to continue.
**What it sounds like:** "I can't pivot now — I've built too much." "We're so close, just one more sprint."
**Antidote:** Ask: "If you were starting fresh today with no code written, would you build this?" If no, the sunk cost is the only thing keeping you on this path.
**Integration:** The kill criteria in risk-assessment.md exist specifically to pre-commit to reversal regardless of sunk costs.

### 1.2 Confirmation Bias
**Detection:** The founder only cites evidence that supports their preferred outcome.
**What it sounds like:** "Everyone I've talked to loves the idea." "The data clearly shows we should..."
**Antidote:** Ask: "What evidence would change your mind? Have you looked for that evidence specifically?" If they can't name disconfirming evidence they've sought, confirmation bias is likely operating.
**Integration:** Reference class forecasting (quantitative-tools.md) forces comparison against base rates rather than curated anecdotes.

### 1.3 Planning Fallacy
**Detection:** Time and cost estimates are consistently optimistic relative to comparable past projects.
**What it sounds like:** "I can build that in 2 weeks." "We'll be profitable by month 3."
**Antidote:** Apply the "outside view" (Kahneman): How long did similar projects take other people? RevenueCat data: median time to $1K MRR is 65 days; median 12-month revenue is $50/month. Compare the founder's projections against these base rates.
**Integration:** The quantitative-tools.md scenarios use P25/P50/P75 from benchmark data, not the founder's estimates.

### 1.4 Survivorship Bias
**Detection:** Strategic reasoning based on what successful companies did, ignoring the thousands that did the same thing and failed.
**What it sounds like:** "Noom did it this way and they're worth $1B." "MrBeast says to..."
**Antidote:** Ask: "How many companies tried this approach and failed? What made the survivors different — was it the strategy, or something else (timing, resources, luck)?"
**Integration:** The pre-mortem (risk-assessment.md) forces equal creative effort on failure scenarios.

### 1.5 Overconfidence
**Detection:** HIGH confidence ratings on decisions where the evidence base is thin.
**What it sounds like:** "I'm sure this will work." "There's no way users won't want this."
**Antidote:** The decision journal's calibration scoring (decision-journal-protocol.md) directly measures overconfidence. If your HIGH-confidence calls are right <75% of the time, you're systematically overconfident.
**Integration:** Track in the decision journal. After 10+ decisions, the pattern extraction will surface calibration data.

### 1.6 Identity Attachment
**Detection:** The founder treats criticism of the product/strategy as personal criticism.
**What it sounds like:** "This IS me." "You don't understand what I'm trying to build." Resistance to negative user feedback that feels like rejection.
**Antidote:** Separate the layers: "Your Foundation (mission) can stay the same while your Strategy (approach) changes completely. Pivoting the strategy isn't abandoning the mission — it's finding a better way to serve it."
**Integration:** The pyramid model explicitly separates identity (Foundation) from approach (Strategy) from implementation (Execution). Changes at higher layers don't require changes at lower layers.

---

## 2. Energy Management Framework

Solo founders fail more often from energy misallocation than from bad strategy. Distinguish:

### "Productive Hard" vs "Spinning Hard"

| Productive Hard | Spinning Hard |
|----------------|--------------|
| Feels uncomfortable but purposeful | Feels busy but aimless |
| Connected to a pyramid layer outcome | Activity without clear connection to outcomes |
| You can name what you'll know/have when done | You couldn't explain what finishing looks like |
| Examples: user interviews, difficult design decisions, confronting bad metrics | Examples: redesigning the settings page for the 4th time, endless research without a decision, building features nobody asked for |

**The test:** "If I stopped doing this right now, what specific outcome would not happen?" If you can't answer clearly, you're spinning.

### Energy Allocation by Pyramid Layer

| Layer | Energy Type | Solo-Founder Trap |
|-------|-----------|-------------------|
| **Foundation** | Thinking, talking to users, confronting uncomfortable truths | Avoiding Foundation work by staying busy with Execution |
| **Strategy** | Deciding, saying no, making trade-offs | Treating Strategy as a one-time event instead of ongoing discipline |
| **Execution** | Building, shipping, iterating | Defaulting to Execution because it feels productive (coding > thinking) |

**The most common misallocation:** Solo founders spend 80%+ of their energy on Execution (building) and <5% on Foundation (talking to users, validating assumptions). This inverts the appropriate ratio for pre-launch.

**Suggested pre-launch allocation:**
- Foundation: 30% (user conversations, market validation, assumption testing)
- Strategy: 20% (positioning, pricing, channel selection, saying no)
- Execution: 50% (building the product)

**Post-launch shift:**
- Foundation: 15% (ongoing user conversations, churn interviews)
- Strategy: 15% (metric review, channel optimisation, partnership evaluation)
- Execution: 70% (iteration, feature development, maintenance)

---

## 3. Decision Fatigue Protocol

### Detection

Decision fatigue shows up as:
- Procrastinating on all decisions (even small ones)
- Making rapid decisions without consideration (just to clear the backlog)
- Returning to previously-settled decisions ("should I reconsider the pricing?")
- Physical exhaustion disproportionate to actual work done

### The Triage Response

When decision fatigue is detected, apply this triage:

**Step 1: Sort by reversibility**
| Reversibility | Action | Example |
|:-------------:|--------|---------|
| Easy | Decide now. Pick the option that's fastest to test. | Button colour, copy variant, feature order |
| Moderate | Decide this week. Time-box 30 minutes of analysis. | Pricing tier structure, launch channel, trial length |
| Hard | Decide deliberately. Use full strategist framework. | Market choice, pivot, partnership commitment |

**Step 2: Batch the easy ones**
Block 30 minutes. Make every Easy-reversibility decision in one batch. Write them down. Don't revisit.

**Step 3: Protect the hard ones**
Schedule hard decisions for your highest-energy time (typically morning). Never make irreversible decisions when fatigued — defer to tomorrow.

**Rule:** If you've been making decisions for >3 hours straight, stop. The quality of decisions 4+ hours into a decision marathon is measurably worse (Danziger et al. 2011 — judges' parole decisions degraded to near-zero before breaks).

---

## 4. The "Which Hat" Check

Solo founders context-switch constantly between roles. Explicitly naming the current mode improves focus and prevents the wrong mode from contaminating decisions.

| Hat | Mode | Decision type | Watch out for |
|-----|------|--------------|--------------|
| **Builder** | Heads-down execution | Technical, implementation | Staying in Builder mode when the question is strategic |
| **Strategist** | Analysis, trade-offs | Business model, positioning | Over-analysing when the question just needs a quick build-and-test |
| **Researcher** | Learning, validation | What's true about the market/users | Researching indefinitely to avoid building |
| **Marketer** | Distribution, messaging | Content, channels, partnerships | Marketing before the product is worth marketing |
| **Operator** | Maintenance, support | Keeping things running | Spending all energy on ops instead of growth |

**Integration:** At the start of each strategist session, note which hat the founder is wearing. If they're asking a Builder question but the problem is a Strategist problem (or vice versa), flag the mismatch.

---

## 5. Emotional State Response Patterns

Extends Step 0 point 3 ("Read emotional state from tone"):

| Detected State | What's really happening | Response approach |
|---------------|----------------------|-------------------|
| **Overwhelmed** | Too many open decisions; no prioritisation framework | Change Velocity Sort → narrow to 1 action |
| **Excited/Rushing** | New idea or positive signal triggering premature commitment | Apply feasibility brake; run DVF before committing |
| **Anxious** | Uncertainty about something they can't control | Separate controllables from uncontrollables; focus on controllables |
| **Frustrated** | Expected outcome didn't happen; might be wrong diagnosis | Re-diagnose the layer; the frustration often signals they're working on the wrong layer |
| **Burned out** | Sustained spinning-hard energy + insufficient Foundation/Strategy attention | Energy audit (§2); the cure is usually less Execution, more thinking |
| **Defensive** | Identity attachment (§1.6) or sunk cost (§1.1) is being challenged | Acknowledge the emotion first; then separate layers |

**Rule:** Acknowledge the emotional state briefly — one sentence. Then redirect to structure. "I can hear you're overwhelmed. Let me sort this." Not: extensive emotional processing (that's not this skill's job) or ignoring the emotion entirely (that produces advice that won't be followed).
