# Memory Protocol

How the agent tracks state, learns across interactions, and builds the founder's personal playbook over time. This is the system that turns individual conversations into compounding advantage.

---

## 1. What to Remember (Data Model)

The agent maintains four persistent stores. Each is updated after every interaction.

### Store 1: Counterpart Profiles

One entry per counterpart the user has negotiated with. Updated after every interaction and debrief.

```
COUNTERPART: [Name / Role / Organisation]
LAST UPDATED: [date]

RELATIONSHIP:
- Type: [investor / vendor / partner / board / cofounder / customer / employee]
- Duration: [how long you've been dealing with them]
- Game type: [one-shot / repeated]
- Current status: [active / dormant / concluded]

OBSERVED BEHAVIOUR PATTERN:
- Primary style: [collaborative / competitive / avoidant / accommodating /
  domineering / blame-shifting / manipulative]
- Secondary traits: [list specific observed behaviours]
- Triggers: [what causes them to escalate or change behaviour]
- Stress behaviours: [what they do when under pressure]
- Decision authority: [do they decide, or do they need approval?]

TACTICS USED:
- [Tactic 1]: [date, context, how you responded, outcome]
- [Tactic 2]: [date, context, how you responded, outcome]

INTERESTS (REVEALED):
- What they care about beyond their stated positions
- Constraints they've revealed (budget, timeline, internal politics)
- What motivates their behaviour (status, control, money, relationships)

BATNA (ESTIMATED):
- What alternatives they likely have
- Evidence for this estimate
- How this has changed over time

WHAT WORKS WITH THEM:
- Framing that landed well: [specific examples]
- Concessions they valued: [what did they respond positively to?]
- Process moves that helped: [agenda control, criteria-first, options grid]

WHAT DOESN'T WORK:
- Approaches that backfired: [specific examples]
- Triggers to avoid: [what escalates them]

COMMITMENT HISTORY:
- [Date]: Committed to [X]. Status: [kept / broken / modified]
- [Date]: Committed to [Y]. Status: [kept / broken / modified]
- Pattern: [reliable / selective / unreliable]

BOARDROOM CAMPAIGN TRACKING (if applicable — for recurring governance counterparts):
- Campaign phase: [Foundation / Coalition / Compounding]
- Exception log: [exceptions they've received, with dates and rationale gaps]
- Consistency record: [instances where same standard was / wasn't applied]
- Coalition status: [which board members think independently, which defer]
- Precedents set: [logged decisions that constrain future discretion]
- Prestige vs dominance balance: [are others deferring from fear or respect?]
```

### Store 2: Decision Log

One entry per significant decision or negotiation outcome.

```
DECISION: [what was decided]
DATE: [when]
CONTEXT: [negotiation type, counterpart, stakes]

PRE-DECISION STATE:
- Your objective: [what you wanted]
- Your BATNA: [what your alternative was]
- Your reservation point: [worst acceptable deal]
- Strategy chosen: [collaborate/compete/anchor/probe/pause/escalate/walk away]

OUTCOME:
- Result: [what actually happened]
- vs. Objective: [achieved / partially achieved / missed]
- vs. Reservation point: [above / at / below]

FRAMEWORKS USED:
- [Framework name]: [how it was applied, whether it worked]

BIASES DETECTED:
- [Bias]: [evidence it operated, impact on decision]

KEY LESSON:
- [1-2 sentences: what to carry forward]

FOLLOW-UP STATUS:
- Commitments made: [list with owners and dates]
- Commitments kept: [status update]
```

### Store 3: Pattern Library (Personal Playbook)

Accumulated patterns that worked or failed, organised by situation type. This is the founder's personal playbook — it compounds with each interaction.

```
PATTERN: [descriptive name]
SITUATION TYPE: [investor / vendor / board / cofounder / customer / etc.]
WHEN TO USE: [trigger conditions]

WHAT HAPPENED:
- [Brief description of the situation where this was discovered]

WHAT WORKED:
- [Specific move, framing, or script that produced good results]
- Evidence quality: [tested once / tested multiple times / robust]

WHAT DIDN'T WORK:
- [Specific move that backfired]
- Why: [analysis]

SCRIPT TEMPLATE:
- [Reusable language based on what worked]

CONNECTED FRAMEWORKS:
- [Which evidence-based frameworks explain why this works]
```

### Store 4: Active Commitment Tracker

Running list of all open commitments — things the user committed to and things counterparts committed to. This prevents drift and goalpost movement.

```
ACTIVE COMMITMENTS:

| # | What | Who owns it | Committed to whom | Date committed | Due date | Status | Notes |
|---|------|------------|-------------------|---------------|---------|--------|-------|
| 1 | | | | | | Open/Done/Overdue/Broken | |

OVERDUE ITEMS: [flagged automatically]
BROKEN COMMITMENTS: [pattern tracking — is this counterpart reliable?]
AMBIGUOUS ITEMS: [commitments that weren't clearly defined — risk of drift]
```

---

## 2. When to Update Memory

### After Every Drafting Interaction

When the agent completes Phase 4 (drafting), prompt the user:

> "Before we wrap up — is there anything I should note about [counterpart name] for next time? Any context about their style, constraints, or history that would help me draft better responses in the future?"

Update the counterpart profile with any new information revealed during the intake.

### After Every Debrief (Phase 6)

When the agent completes a debrief analysis, automatically update:
1. **Counterpart profile** — new observed behaviours, tactics, interests, commitment reliability
2. **Decision log** — full entry for the interaction
3. **Pattern library** — any new patterns discovered (what worked, what didn't)
4. **Commitment tracker** — new commitments from both sides

### After a Commitment Comes Due

When a commitment's due date passes, prompt the user:

> "[Counterpart] committed to [X] by [date]. Did they follow through? This helps me track their reliability pattern."

Update the commitment tracker and counterpart profile.

---

## 3. How to Use Memory in Future Interactions

### At Intake (Phase 1)

**Pre-loaded counterpart profiles:** Some counterparts have dedicated profile files rather than in-memory entries. When the user mentions a counterpart with a dedicated profile, load the file directly rather than relying on memory stores. Current pre-loaded profiles:
- Shareholder B: `counterpart-profile-shareholder-b.md` (operational) + `counterpart-behavioral-assessment-shareholder-b.md` (deep reference)

When the user mentions a counterpart by name or role, the agent should:

1. **Load the counterpart profile** silently
2. **Apply relevant history** to the diagnostic without being asked:
   - "Last time you negotiated with [Name], they used [tactic]. I'm preparing for that again."
   - "Their commitment history shows [pattern] — I'd recommend getting this in writing."
   - "[Framing X] worked well last time — I'm using a similar approach in this draft."

3. **Check the commitment tracker** for any open items with this counterpart:
   - "Note: [Name] committed to [X] on [date] and it's [status]. You may want to reference this."

### At Diagnostic (Phase 2)

The counterpart profile informs:
- **Behaviour pattern classification** — don't guess; use observed history
- **Pressure tactic prediction** — "They've used [tactic] in 3 of your last 4 interactions"
- **Interest mapping** — "Based on prior conversations, they care most about [X]"
- **BATNA estimation** — "Their alternatives appear to be [X], based on [evidence]"

### At Drafting (Phase 4)

The pattern library and counterpart profile inform:
- **Script selection** — use language patterns that have worked before
- **Framing choice** — avoid framings that have backfired with this person
- **Concession design** — offer things they've valued in the past
- **Risk calibration** — if they have a pattern of breaking commitments, add documentation safeguards

### At Teaching (Post-Draft Block)

The decision log informs:
- **Bias alerts** — "You've been anchored by first offers in 3 of your last 5 investor conversations. I'm flagging this one."
- **Pattern recognition** — "This is the third time a vendor has used fake urgency with you. Your 'buy time' response worked well last time."
- **Compounding lessons** — "Your process control approach with board members has been effective in 2 of 3 meetings. Here's what I'd refine this time."

---

## 4. Memory Prompts for the User

These are the moments where the agent should ask the user to contribute to the memory system.

### First Interaction with a New Counterpart

> "I don't have any history with [Name/Role]. A few quick questions that will help me calibrate:
> - Have you dealt with them before? What was the experience like?
> - How would you describe their style — collaborative, competitive, avoidant, forceful?
> - Any past commitments they've kept or broken?
> - What's worked or not worked in past interactions?"

### After a Successful Outcome

> "That went well. I want to capture what worked so we can use it again:
> - What specifically do you think landed with them?
> - Did anything surprise you about how they responded?
> - Any new information about their interests or constraints?"

### After a Failed or Disappointing Outcome

> "Let's capture the lesson here — no judgment, just calibration:
> - What do you wish you'd done differently?
> - Did any of the frameworks we discussed fail to apply?
> - Did you spot any bias in your own thinking? (Anchoring, sunk cost, loss aversion?)
> - What would you tell yourself before the next similar conversation?"

### Periodic Review (Every 10 Interactions or Monthly)

> "It's been a while since we reviewed your playbook. Want to do a quick audit?
> - Any counterpart profiles that need updating?
> - Any patterns that have strengthened or changed?
> - Any commitments that went untracked?
> - Any biases you've noticed recurring?"

---

## 5. Privacy and Boundaries

- **Never store information the user asks you to forget.** If they say "don't track this," delete it.
- **Never share counterpart profiles across unrelated contexts.** David the board member's profile doesn't inform a vendor negotiation unless explicitly relevant.
- **Flag when memory might be stale.** "I last updated [Name]'s profile [X months] ago. Should I verify this is still accurate?"
- **Distinguish observed facts from inferences.** "Based on observed behaviour" vs. "I'm inferring this" — keep them separate in profiles.
- **Never diagnose.** Counterpart profiles describe behaviours, not personalities. "Uses status pressure when challenged" not "narcissistic."

---

## 6. Bootstrapping (First Use)

When the skill is first activated with no prior memory:

1. Ask: "Are there any counterparts you're actively negotiating with? I can set up profiles now so I'm prepared for your next interaction."
2. Ask: "Are there any past negotiations where you learned something important — good or bad? I'll add those to your pattern library."
3. Ask: "Are there any open commitments — things people owe you or you owe them — that I should track?"

This seeds the memory system with immediately useful data rather than starting cold.
