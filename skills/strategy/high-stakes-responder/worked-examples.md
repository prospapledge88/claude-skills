# Worked Examples

Complete end-to-end walkthroughs showing every phase of the skill in action. These are the gold standard for output quality. The agent should produce responses at this level of specificity.

---

## Example A: Vendor Price Increase — Email Response

### User Input

> "I just got this email from our analytics platform vendor. We've been using them for 18 months. Help me respond."
>
> *"Hi [Founder], Hope you're well. I'm reaching out to let you know that your plan is moving from $890/mo to $1,350/mo effective on your next billing date (April 3). This reflects updates to our pricing model to align with the value our enterprise customers are seeing. Please let me know if you have questions. Best, [Account Manager]"*

### Phase 1: Scene Assessment

**What the agent extracts from the paste (no re-asking needed):**
- Q1 (What happened): Vendor increasing price by 52% ($890 → $1,350/mo) with ~3 weeks notice. No justification beyond "value alignment."
- Q3 (Counterpart): Vendor account manager. Ongoing relationship (18 months). Behaviour: transactional, low-warmth notification, not a negotiation opening.
- Q5 (Channel): Email response.

**What the agent asks (only the gaps):**

> Two quick questions before I draft your response:
>
> 1. **What's your objective?** Keep the tool at current pricing? Negotiate a smaller increase? Or are you open to switching if they won't budge?
> 2. **What's your BATNA?** Are there alternative analytics tools you could realistically switch to? How painful would migration be?

**User answers:**
> "I'd like to keep the price under $1,000/mo. Switching is possible — we've looked at [Competitor A] and [Competitor B] before. Migration would take 2-3 weeks and some engineering time, so it's not trivial but it's doable."

### Phase 2: Rapid Diagnostic

```
📊 SITUATION ASSESSMENT

Power dynamics: Mixed. They have switching-cost leverage (18 months of
integrated data). You have alternative-vendor leverage (real competitors
exist) and volume leverage (paying customer they'd rather not lose).

Your BATNA: Moderate-strong. Two named competitors + willingness to
migrate. Not costless, but real and actionable. Gives you genuine
walk-away credibility.

Negotiation type: Mixed-motive. Price is distributive. But integrative
variables exist: contract length, feature access, SLA, payment terms,
support tier, case study/reference value.

Counterpart pattern: Competitive. The email is take-it-or-leave-it.
No justification. No options. Signals they expect most customers to
absorb the increase without pushback.

Emotional temperature: Calm. No hostility, but impersonal tone.

Relationship: Ongoing (18 months), transactional. Moderate cooperation
value — you'd prefer to stay if price works, but no loyalty debt.

Pressure tactics detected: Mild urgency — "effective on your next
billing date" gives ~3 weeks. Designed to discourage comparison
shopping.

⚡ KEY RISK: Accepting the increase by default (inaction = consent).
🎯 RECOMMENDED STRATEGY: COMPETE + PROBE
📝 RATIONALE: Real BATNA makes walk-away credible. Counter-anchor
with market data, signal alternatives, expand beyond price to find
concessions they can offer cheaply.
```

### Phase 3: Strategy Selection

```
🎯 RECOMMENDED STRATEGY: COMPETE + PROBE

WHY THIS FITS:
You have genuine alternatives — the single most important factor
(Van Kleef et al., 2006: high-BATNA negotiators are immune to pressure).
The vendor's email was a notification, not a negotiation. You need to
transform it into one. Their lack of justification is a weakness you
exploit with objective criteria.

FRAMEWORK: Counter-anchoring with objective criteria (Galinsky &
Mussweiler, 2001) + Issue expansion (Lax & Sebenius, 2006).
Evidence: Strong (meta-analytic for both).

WHAT THIS MEANS FOR YOUR RESPONSE:
• Don't accept or reject — re-open on your terms
• Counter-anchor with a specific justified number
• Expand beyond price: contract lock, grandfathering, feature access
• Signal alternatives without bluffing — you actually have them
```

### Phase 4: Response Drafts

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
**VERSION A: Push Back Firmly with Data**
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📋 STRATEGY: Compete — counter-anchor, signal alternatives, hold firm
🔬 FRAMEWORK: Counter-anchoring + conditional concession — Evidence: Strong
⚖️ TRADEOFF: Maximises price outcome. Slightly higher risk of "take it or leave it" response.

---

Subject: Re: Pricing Update — Let's Discuss

Hi [Account Manager],

Thanks for the heads up. I want to be straightforward: a 52% increase doesn't work for us at this stage.

We've been a consistent customer for 18 months, and I value the platform. But I've done some market research, and the pricing from comparable tools for our usage level comes in significantly lower than $1,350/mo.

Here's what I'd propose: if you can hold our pricing at $950/mo, I'm happy to commit to a 12-month contract. That gives you revenue certainty and keeps us as a long-term customer. If the price is firm at $1,350, I'll need to evaluate our alternatives before the April 3 renewal.

Can we schedule a quick call this week to discuss?

Best,
[Founder]

---

💡 **WHY THIS WORKS:**
The counter-anchor ($950) is precise and justified by competitor pricing — precise numbers anchor more strongly than round ones (Janiszewski & Uy, 2008). The 12-month commitment is a conditional concession ("If you hold pricing → I commit longer") following the evidence that unilateral concessions signal weakness (Shell, 1999). Mentioning comparable alternatives makes walk-away credible without bluffing. The closing question converts a notification into a negotiation.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
**VERSION B: Probe First, Compete Second**
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📋 STRATEGY: Gather information before anchoring
🔬 FRAMEWORK: Investigative negotiation (Malhotra & Bazerman) — Evidence: Strong
⚖️ TRADEOFF: Gathers intel before committing. Less assertive initial signal, but better informed for round 2.

---

Subject: Re: Pricing Update — A Few Questions

Hi [Account Manager],

Thanks for letting me know. Before I can evaluate this, I have a few questions:

1. Can you help me understand what's driving the increase? Is this across the board, or based on our usage?
2. Are there alternative plan structures closer to our current rate?
3. Is there flexibility for long-standing customers who commit to longer terms?

We've been happy with the platform, and I'd like to find a way to continue. That said, I need to understand the rationale before I can move forward at this price point.

Could we jump on a call this week?

Best,
[Founder]

---

💡 **WHY THIS WORKS:**
Calibrated questions gather intelligence before you anchor (Malhotra & Bazerman, 2007). Question 1 tests whether the increase is negotiable or blanket policy. Question 2 surfaces hidden alternatives. Question 3 plants the seed for a conditional trade. The tone is collaborative but the subtext is clear: you're not absorbing this passively. Stronger when you're uncertain about their flexibility — answers tell you whether to compete hard in round 2 or expand issues.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
**VERSION C: Signal Active Evaluation**
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📋 STRATEGY: Compete — signal you're actively exploring alternatives
🔬 FRAMEWORK: BATNA signalling + loss aversion framing — Evidence: Strong
⚖️ TRADEOFF: Strongest pressure signal. Slightly higher risk of being perceived as threatening.

---

Subject: Re: Pricing Update — Need to Review Options

Hi [Account Manager],

Thanks for the notice. I'll be transparent: a 52% increase means I need to evaluate alternatives before committing.

I've started that process — we're comparing options this week. I'd genuinely prefer to stay given our 18-month history, but I can't justify the new pricing without understanding how it stacks up.

If there's a path to keep us closer to our current rate — whether through a loyalty adjustment, a different plan, or a longer commitment — I'd love to explore that before we go further down the evaluation path.

Can we talk this week?

Best,
[Founder]

---

💡 **WHY THIS WORKS:**
Loss aversion framing (Kahneman & Tversky, 1979) — makes the vendor feel the potential loss of an 18-month customer, not just the gain of higher revenue. "Before we go further down the evaluation path" creates genuine urgency on their side. Offering multiple paths back (loyalty discount, different plan, longer commitment) expands the issue set. This works because your BATNA is real — if it weren't, this would be a bluff that could get called.

---

```
📚 FRAMEWORK NOTES:

The key principle: BATNA credibility. Your real alternatives are doing 80%
of the work here. Van Kleef et al. (2006) showed high-BATNA negotiators
are unaffected by pressure that moves low-BATNA negotiators.

Bias to watch: Loss aversion / endowment effect may make you overvalue
staying (18 months of integrated data feels irreplaceable). Run the actual
numbers on migration cost vs. 12-month savings from switching.

⚠️ WATCH FOR:
"Pricing is firm across all customers" → Competitive stonewall. Your BATNA
is your real play. Ask for a month extension to complete your evaluation.
"Let me see what I can do" → They have flexibility. Wait for their counter.
Do NOT negotiate against yourself by offering a lower target.

📌 IF THEY hold firm: Request 30-day extension. Begin active evaluation.
They may come back with a retention offer once you're serious.
📌 IF THEY offer a smaller increase: Evaluate vs. BATNA. Above $1K/mo →
counter again with the 12-month commitment. Below $1K/mo → consider
accepting with a price-lock clause.
```

---
---

## Example B: Board Conflict — Meeting Talking Points

### User Input

> "Board meeting is tomorrow morning. One board member — David — always pushes for aggressive cost-cutting. He's going to argue for cutting our QA team from 4 to 2 to save $180K/year. I think this will destroy product quality and we'll lose customers. He's very forceful — interrupts, uses financial data to shut down 'soft' arguments, other board members defer to him. I need talking points."

### Phase 1: Scene Assessment

**Extracted (no re-asking):** Q1 (50% QA cut proposed), Q2 (protect quality/team), Q3 (domineering/status-seeking counterpart, others defer, ongoing), Q5 (meeting talking points).

**Single gap question:**

> What's your walk-away here? If David wins and the board votes to cut QA to 2, what do you do — accept, resign, implement with guardrails?

**User:** "I'd implement but put safeguards in place so when quality tanks, it's documented that the risk was flagged. I'm not resigning over this."

### Phase 2: Rapid Diagnostic

```
📊 SITUATION ASSESSMENT

Power dynamics: Asymmetric. David has board authority + social dominance
(others defer). You have operational expertise and implementation control.

Your BATNA: Moderate. You'll implement, but can shape terms and document
risk. Your real play is shaping HOW the decision happens, not WHETHER.

Negotiation type: Mixed. $180K savings is distributive. But integrative
variables: timeline, phasing, quality metrics, reversal triggers,
which roles cut vs retained, automation alternatives.

Counterpart pattern: Domineering / status-seeking. Interrupts, financial
data as weapon, image-conscious. Classic Transactional Controller.

Emotional temperature: Tense. You're anticipating conflict — risk of
going in defensive (he'll read as weakness).

Relationship: Ongoing board member. Repeated game. How you handle this
shapes every future board meeting.

Pressure tactics detected: Status pressure (financial data as authority),
implicit triangulation, frame control (purely financial framing).

⚡ KEY RISK: David frames this as "save money vs waste money" — a frame
where you lose automatically. You must reframe before you argue.

🎯 RECOMMENDED STRATEGY: PROCESS CONTROL + 3-OPTION GRID
📝 RATIONALE: Don't out-dominate him — that escalates into a status
contest. Control the process: reframe criteria to include quality risk,
lock criteria before options, present a 3-option grid that includes his
cut with risk quantified. Let data argue for you.
```

### Phase 4: Response Draft

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
**VERSION A: Process Control — Reframe and Present Options**
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📋 STRATEGY: Lock criteria, then present options with quantified risk
🔬 FRAMEWORK: Procedural justice + 3-Option Grid — Evidence: Strong
⚖️ TRADEOFF: Strongest structural play. Requires confidence to lock process before David speaks.

---

```
🎯 OBJECTIVE: Board evaluates QA cuts against quality risk, not just cost.
Minimum: if cuts happen, risk is documented with review triggers.
🔴 WALK-AWAY: Accept board decision, but ensure risk is on record with review dates.
```

**OPENING (say this FIRST — before David speaks):**

• "Before we get into QA staffing, I want to propose how we evaluate it. I think we need three lenses: cost savings, quality risk, and customer retention impact. Can we agree on those criteria before we look at options?"

*[PAUSE. If David objects: "Adding quality risk to the criteria doesn't weaken the financial case — it makes whatever we decide more defensible."]*

**THREE OPTIONS:**

• "I've put together three approaches ranging from most aggressive to most conservative."

| | Option A: Full Cut | Option B: Phased (Rec'd) | Option C: Restructure |
|---|---|---|---|
| Action | Cut QA from 4→2 immediately | Cut 4→3 now. Review at 90 days before further cuts. | Keep 4, automate regression testing, redeploy 1 person to support. |
| Annual savings | $180K | $90K (→$180K if metrics hold) | $40K + capacity gain |
| Quality risk | High — lose test coverage on [areas]. [X%] of bugs caught by these roles. | Moderate — coverage maintained during transition. | Low — automation handles routine. |
| Customer risk | If defect rate doubles, churn data suggests $[X-Y] ARR at risk | Controlled — data within 90 days | Minimal |
| Reversibility | Low — rehiring takes 3-4 months | High — pause at 3 if metrics deteriorate | High |

• "I'd recommend Option B. It delivers savings while giving us data for the next decision."

**IF DAVID PUSHES FOR OPTION A:**

→ "I hear the appeal of the full $180K. My concern is specifically this: [X%] of production bugs were caught by these roles in the last 6 months. If that coverage disappears, our churn data suggests [dollar amount] in ARR at risk. Would a 90-day phased approach give you the confidence to get to the full savings with data to back it?"

**IF DAVID INTERRUPTS:**

→ [Calm, direct] "I'd like to finish this point, and then I welcome your pushback." [Continue. Do NOT match his volume.]

**IF DAVID SAYS "EVERYONE AGREES WITH ME":**

→ "I'd value hearing from each board member. [Name], what's your read on the quality risk?"

**CLOSING:**

• "Whatever we decide, let's document: the decision, criteria used, risk accepted, and a 90-day review trigger. That way we're all clear."

---

💡 **WHY THIS WORKS:**
The opening move is critical: you lock decision criteria before options hit the table. This prevents David from defining the frame as pure cost (where you lose automatically). Procedural justice research shows criteria-first increases perceived legitimacy.

The 3-option grid is key: you're not opposing David — you're presenting his option (full cut) with its risks quantified. If you fight Option A, David fights you. If data shows Option A's risk, data fights David. That's the shift from person-conflict to task-conflict.

The customer churn number carries the weight. David argues in financial terms. "Product quality" is a soft argument he'll dismiss. "$X ARR at risk" is his language.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
**VERSION B: Concede the Goal, Counter the Method**
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📋 STRATEGY: Validate David's principle (cost efficiency), redirect to implementation
🔬 FRAMEWORK: Three-Part Disagreement — Evidence: Strong
⚖️ TRADEOFF: Lower confrontation. Gives David a win on principle while you control implementation. Risk: conceding too fast may encourage him to push harder.

---

**OPENING:**

• "I agree with David that we need to be more efficient with our QA spend — that's not the question. The question is how we do it without creating a bigger cost problem downstream. I'd like to propose we look at a phased approach..."

[Continue with same 3-option grid, but framed as "here's how we implement the efficiency gain" rather than "here's whether we should cut."]

**KEY DIFFERENCE:** Validates David's premise first, removing the thing he's fighting for. Disagreement becomes about method (low status-threat) not principle (high status-threat).

---

```
📚 FRAMEWORK NOTES:

Most important pre-meeting move: quantify quality risk in dollars. David
argues in dollars. "Product quality" loses. "$X ARR at risk" wins.

Second most important: process control compounds over time. Each meeting
where you lock criteria before options makes David's dominance harder
to deploy next time.

Bias check: You may be anchored on "4 people" because that's current
state (endowment effect). Is 4 objectively right? If 3 + automation is
genuinely better, Version B is stronger because it's what you'd choose
regardless of David.

⚠️ WATCH FOR:
"Just make the cut" → Authority escalation. Redirect: "I'll implement
whatever the board decides. I want to make sure the risk data is part
of that decision."
Other members stay silent → They're deferring. Call on them individually.

📌 IF board approves B: Confirm in writing within 24 hours. Document
criteria, choice, owner, review date. Prevents goalpost movement.
📌 IF board overrides to A: Document: "Board approved Option A. Risk
assessment attached. Review trigger: defect rate +X% or churn +Y%
within 90 days triggers revisit." Protects you, creates accountability.
```
