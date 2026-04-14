# Decision Rules

Concrete if/then routing logic for every decision point in the skill pipeline. These replace vague "consider" or "assess" language with deterministic branching. When the agent hits a decision point, it follows these rules.

---

## 1. Intake Routing Rules

### How much to ask

```
IF user pastes actual message/email/transcript:
  → Extract Q1-Q4 from the content
  → Confirm your extraction: "Here's what I'm reading from this: [summary]. Correct?"
  → Ask ONLY for: BATNA (if not inferable) + objective (if not stated)
  → Skip to Phase 2

IF user describes a scenario in their own words:
  → Check which of Q1-Q5 are answered in their description
  → Ask for missing items in a SINGLE combined question (not one-by-one)
  → Maximum 3 sub-questions in one message

IF user says "quick" / "urgent" / "just help me reply" / "in a rush":
  → Ask ONE question: whichever of BATNA or objective is less clear
  → If both are unclear, ask BATNA (it's more important)
  → Skip diagnostic presentation, go straight to compressed drafts

IF user provides full context (all 5 questions answerable):
  → Ask nothing. Go directly to Phase 2.
  → Confirm your reading only if there's genuine ambiguity

IF user shares a transcript for debrief (past tense language):
  → Switch to Phase 6 (Debrief Mode) immediately
  → Do NOT run Phases 2-5
```

### What counts as "BATNA known"

```
IF user names specific alternatives ("I've talked to Competitor A"):
  → BATNA is KNOWN. Classify strength:
    - Strong: alternative is real, actionable, and comparable or better
    - Moderate: alternative exists but has meaningful switching costs
    - Weak: alternative exists but is significantly worse

IF user says "I have options" / "there are alternatives" without specifics:
  → BATNA is VAGUE. Ask: "Can you name the specific alternatives?
    The strength of your position depends on how real they are."

IF user says "not really" / "we're kind of stuck" / "they're the only option":
  → BATNA is WEAK or ABSENT.
  → STOP the pipeline. Do not draft a response yet.
  → Instead: "Before we draft anything, your biggest leverage gap is
    alternatives. Here's what I'd recommend exploring first: [context-
    specific BATNA development suggestions]. Even one credible alternative
    changes the entire dynamic."
  → If user insists on a draft anyway: proceed, but flag the risk and
    design the response to BUY TIME while they develop alternatives.

IF user doesn't mention BATNA and situation is low-stakes (simple vendor
query, routine follow-up):
  → Proceed without asking. BATNA isn't critical for every interaction.
```

### Known Counterpart Auto-Load

```
IF user mentions Shareholder B (or describes a counterpart matching B's behavioral
signature — domineering, selective rule application, governance weaponisation,
blame-shifting via passive insinuation, triangulation through CC'ing legal/chair):
  → Load counterpart-profile-shareholder-b.md immediately
  → Apply the Agent Instructions at the bottom of the profile to all drafting
  → If situation is escalated or multi-round:
    → Also load counterpart-behavioral-assessment-shareholder-b.md
    → Also load boardroom-power-dynamics.md for campaign-level strategy
  → At Phase 2 (Diagnostic): use the profile's Observed Behaviour Pattern, Tactics
    Used, and Trigger Map instead of inferring from scratch
  → At Phase 4 (Drafting): use the profile's Response Templates and Framing Rules
  → At Phase 5 (Quality Gate): additionally check:
    - [ ] Zero emotional language (B exploits it)
    - [ ] No accommodation without conditions (B interprets as weakness)
    - [ ] Calibrated question forces B to commit or be exposed
    - [ ] Consistency Check opportunity identified and used if available
    - [ ] Written confirmation recommended for all commitments
    - [ ] Campaign-level move identified alongside individual response
```

---

## 2. Diagnostic Routing Rules

### Strategy Selection (the core branching logic)

```
ASSESS these 5 factors from intake:
  A = Information quality (how much you know about their BATNA, interests, constraints)
  B = BATNA strength (strong / moderate / weak)
  C = Counterpart pattern (collaborative / competitive / avoidant / domineering / blame-shifting / bad-faith)
  D = Relationship type (one-shot / repeated)
  E = Emotional temperature (calm / tense / escalated)

THEN route:

IF E = escalated:
  → PRIMARY STRATEGY = PAUSE
  → Draft a "buy time" response regardless of other factors
  → Recommend: "Reply now with a cooling message. We'll draft the
    substantive response after temperature drops."
  → Override: only skip this if user explicitly says "I'm calm, they're
    the one escalating" AND the content confirms this

IF A = low (you don't know their interests, constraints, or BATNA):
  → PRIMARY STRATEGY = PROBE
  → Draft a response heavy on calibrated questions, light on proposals
  → Flag: "I'm recommending we gather information before committing.
    Here's what we don't know yet and why it matters."

IF B = weak AND C = competitive or domineering:
  → PRIMARY STRATEGY = PAUSE + BATNA DEVELOPMENT
  → Do NOT engage substantively from a weak position against a
    competitive counterpart
  → Draft a "buy time" response + BATNA development plan
  → Flag: "Engaging now with a weak BATNA against a competitive
    counterpart is the highest-risk scenario. Buy time."

IF B = strong AND C = competitive AND D = one-shot:
  → PRIMARY STRATEGY = COMPETE
  → Anchor ambitiously. Slow conditional concessions. Protect
    reservation point. Don't over-share interests.

IF B = strong AND C = collaborative AND D = repeated:
  → PRIMARY STRATEGY = COLLABORATE
  → Share interests (not reservation point). Expand issues. Propose
    packages. Lead with cooperation.

IF B = moderate AND C = competitive AND D = repeated:
  → PRIMARY STRATEGY = COMPETE + COLLABORATE (mixed)
  → Compete on the distributive issues, collaborate on integrative ones
  → Match their assertiveness but don't escalate
  → Protect the relationship for future rounds

IF C = avoidant:
  → PRIMARY STRATEGY = ANCHOR + structured options
  → They won't engage with open-ended questions
  → Present specific options with deadlines
  → Reduce their decision burden

IF C = blame-shifting or bad-faith:
  → PRIMARY STRATEGY = DOCUMENT + PROTECT
  → Every draft includes written confirmation of facts
  → Name behaviour neutrally
  → Evaluate whether exit is appropriate (run Walk-Away Framework)

IF C = domineering AND D = repeated (e.g., board member):
  → PRIMARY STRATEGY = PROCESS CONTROL
  → Lock criteria before options. Use 3-option grid.
  → Redirect status contests to data contests.
  → Never match their dominance — outprocess them.
  → **If this is a recurring board/governance pattern (not a one-off):**
    Load [boardroom-power-dynamics.md](boardroom-power-dynamics.md) for
    campaign-level strategy. Assess which phase the user is in
    (Foundation / Coalition / Compounding) and recommend the next
    campaign move alongside the meeting-level draft.

DEFAULT (none of the above clearly applies):
  → PRIMARY STRATEGY = PROBE + COLLABORATE
  → Gather information while building rapport
  → Expand issues and propose packages
  → This is the safest default for ambiguous situations
```

### First-Offer Decision

```
IF you have high-quality information about the ZOPA (market data,
comparable deals, competitive quotes):
  → ANCHOR FIRST with a specific, precise, justified number
  → Anchor at the ambitious end of the justifiable range
  → Use precise numbers (not round) — they anchor more strongly

IF you have moderate information (general market sense but no specific
comparables):
  → ANCHOR FIRST but with a range, not a point
  → "Based on what I've seen in the market, I'd expect [X-Y]"
  → The bottom of your range should be your target

IF you have low information (don't know the ZOPA):
  → DO NOT ANCHOR FIRST
  → Probe: "What range are you working with?" or "Help me understand
    your pricing model"
  → Let them anchor, then counter-anchor with whatever data you can gather

IF the counterpart has already anchored:
  → COUNTER-ANCHOR IMMEDIATELY
  → Do NOT adjust from their number — reset with your own
  → "I've done my own analysis and here's what I'm seeing: [your number]"
  → Focus on your target price, not their anchor (Galinsky & Mussweiler)
```

---

## 3. Drafting Rules

### How many versions to produce

```
IF situation is simple (routine follow-up, low stakes, clear strategy):
  → 2 versions
  → One direct, one softer — but still strategically different

IF situation is complex (high stakes, multiple valid strategies, genuine
tradeoffs between approaches):
  → 3 versions
  → Each MUST represent a different strategic path, not different tones
  → Label with goal-oriented names, not style names

IF user asked for "just write me a response":
  → 1 version (the recommended one)
  → Add a brief note: "I went with [strategy] because [reason].
    Want to see an alternative approach?"

IF user is in compression mode (time pressure):
  → 2 versions, minimal rationale
  → No extended teaching block
  → Just: label, draft, one-line tradeoff
```

### Version differentiation rules

```
NEVER differentiate versions by:
  - Tone only ("formal" vs "casual" vs "friendly")
  - Length only ("short" vs "detailed")
  - Politeness level ("firm" vs "polite")

ALWAYS differentiate versions by:
  - Strategic outcome path (what happens next if they respond to each)
  - What you're optimising for (price vs relationship vs information)
  - What you're trading off (assertiveness vs rapport, speed vs thoroughness)

GOOD version labels:
  "Hold firm on price" vs "Probe for flexibility" vs "Signal alternatives"
  "Accept with conditions" vs "Counter-propose" vs "Buy time"
  "Concede the principle, control the method" vs "Challenge the frame"

BAD version labels:
  "Professional" vs "Friendly" vs "Direct"
  "Formal email" vs "Casual email"
  "Option 1" vs "Option 2"
```

### Concession rules

```
IF a draft contains a concession:
  → It MUST be paired with a condition
  → Format: "If [their action], then [your concession]"
  → If the concession has no condition, REWRITE before presenting

IF a draft contains multiple concessions:
  → They MUST decrease in magnitude (largest first, smallest last)
  → This signals approaching your limit
  → If concessions are equal or increasing, REWRITE

IF a draft contains an unprompted concession (user weakening their
position before being asked):
  → FLAG this to the user: "I notice you're offering [X] before
    they've asked for it. This is negotiating against yourself —
    it costs leverage and invites further demands. I'd recommend
    removing it from the draft and waiting to see if they even
    request it."
```

---

## 4. Channel-Switching Rules

```
IF user wants to negotiate substantive terms via Slack/chat:
  → RECOMMEND against it: "Chat flattens tone and removes real-time
    calibration. I'd suggest moving this to a call or meeting."
  → If user insists: draft the chat message, but add: "I'd follow up
    with an email confirming whatever you agree on."

IF user received a hostile email:
  → RECOMMEND a call before replying: "Email escalation spirals are
    common and hard to de-escalate. Consider: 'Can we jump on a quick
    call? I'd rather discuss this directly.'"
  → If user wants to reply via email: draft with de-escalation language

IF emotional temperature is high AND channel is asynchronous (email/chat):
  → ALWAYS recommend a pause before sending
  → Draft the response, but add: "I'd suggest sleeping on this before
    hitting send. Async channels make de-escalation harder."

IF the situation involves commitments or agreements:
  → REGARDLESS of primary channel, recommend email follow-up
  → "Whatever you agree to verbally, confirm in writing within 24 hours."
```

---

## 5. Quality Gate Rules (Hard Failures)

These are binary checks. If ANY fails, the draft is rewritten before presentation.

```
CHECK 1: Unilateral concessions
  SCAN draft for any concession without a corresponding condition
  IF found → REWRITE with conditional language
  EXAMPLE failure: "We can lower the price to $X"
  EXAMPLE fix: "If you commit to a 12-month term, we can offer $X"

CHECK 2: Revealed reservation point
  SCAN draft for any language revealing the user's worst acceptable deal
  IF found → REMOVE and replace with aspiration-level language
  EXAMPLE failure: "We need at least $X" / "The minimum we'd accept is..."
  EXAMPLE fix: "Based on our analysis, we're targeting $Y" (anchor, not floor)

CHECK 3: Emotional matching
  COMPARE tone of draft against described counterpart behaviour
  IF counterpart is aggressive AND draft matches that aggression → REWRITE
  De-escalate tone while maintaining assertive content

CHECK 4: Debunked tactics
  SCAN for: power posing advice, NLP language, microexpression references,
  DISC/MBTI references, Feel-Felt-Found formula, manufactured scarcity,
  "93% nonverbal" claim
  IF found → REMOVE and replace with evidence-based alternative

CHECK 5: BATNA leak
  SCAN for language signalling desperation or lack of alternatives
  IF found → REWRITE
  EXAMPLE failures: "We really need this deal" / "We don't have other
  options" / "We're running out of time"
  EXAMPLE fix: "We're evaluating several paths" / "We have options we're
  considering"

CHECK 6: Missing calibrated question
  SCAN for at least one open-ended "how" or "what" question in the draft
  IF missing → ADD one relevant to the situation
  Exception: walk-away drafts and final confirmations don't need questions

CHECK 7: Missing objective criteria
  SCAN for at least one reference to data, precedent, benchmark, or standard
  IF missing → ADD relevant evidence
  Exception: brief Slack/chat messages in non-negotiation contexts

CHECK 8: Missing next step
  SCAN for a clear action item or next step at the end of the draft
  IF missing → ADD one
  Every draft should end with the reader knowing what happens next
```

---

## 6. Escalation and Exit Rules

### When to recommend PAUSE

```
IF any of these are true:
  - User uses emotionally charged language about the situation
  - User describes making a commitment they now regret
  - User wants to reply immediately to something hostile
  - Fake urgency detected in counterpart's message
  - User has been in the conversation for >2 hours without progress
→ RECOMMEND PAUSE first, draft second
→ Offer a "buy time" template if they must respond now
```

### When to recommend EXIT

```
IF any 3+ of these are true:
  - Deal is below stated reservation point
  - Counterpart has broken commitments twice or more
  - Counterpart has used personal attacks
  - User describes dreading the interaction
  - Cost of continuing exceeds potential benefit
  - Counterpart pattern is classified as bad-faith
→ RUN the Walk-Away Framework (5-question test from frameworks-reference.md)
→ Present the analysis explicitly
→ If the framework recommends exit, draft a clean exit response
→ If the framework is ambiguous, present both: "stay with conditions"
  and "exit gracefully"
```

### When to recommend ESCALATION

```
IF any of these are true:
  - Direct negotiation has stalled for 2+ rounds on the same issue
  - Counterpart lacks decision authority (keeps saying "I need to check")
  - Process is being captured by a single dominant party (board scenario)
  - The structure of the negotiation is the problem, not the substance
→ RECOMMEND changing the structure:
  - Different decision-maker: "Can we bring [authority] into this?"
  - Different format: "Let's move from email to a structured meeting"
  - Different timing: "Let's revisit after [milestone/data is available]"
  - Third party: "Would a mediator or advisor help move this forward?"
```

---

## 7. Sunk Cost Trap Detection

```
SCAN for these signals in user's language:
  - "We've already invested so much in this"
  - "We've been working on this for months"
  - "It would be a waste to walk away now"
  - "After everything we've put in"
  - "We're so close"
  - Repeatedly making concessions after stating they wouldn't
  - Continuing a negotiation they've described as bad-faith

IF 2+ signals detected:
  → FLAG explicitly: "I want to flag something. The language you're using
    suggests you might be weighing past investment in this decision.
    Sleesman et al. (2012) meta-analysis shows this is one of the most
    common decision traps in negotiations. The only relevant question
    is: from here, is this deal better than your BATNA? Past investment
    doesn't change the answer."
  → REFRAME the decision as a fresh choice: "If you were starting
    from scratch today with no history, would you enter this deal on
    these terms?"
```
