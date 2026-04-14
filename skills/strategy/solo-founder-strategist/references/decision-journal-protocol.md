# Decision Journal Protocol

> Your goal: after every strategic recommendation, offer to log the decision. During monthly reviews, read the journal, score outcomes, and extract patterns. Over time, this builds a calibrated strategic intelligence that improves with every decision.

---

## How It Works

1. **Log** — after every strategic recommendation, append an entry to the journal
2. **Review** — monthly, revisit decisions from 30+ days ago and score outcomes
3. **Extract** — after 10+ scored decisions, identify patterns in what you get right and wrong
4. **Calibrate** — track your strategic batting average over time

---

## Decision Log Format

After delivering any strategic recommendation (Step 4 in the main skill), offer:
"Want me to log this decision for future review?"

If yes, append to `outputs/strategy/decision-journal/JOURNAL.md`:

```markdown
## [YYYY-MM-DD] Decision: [Short title]

**Layer:** [Foundation / Strategy / Execution]
**Framework:** [Which framework tool was used]
**Trigger:** [What prompted this decision — one sentence]

**Options considered:**
1. [Option A] — [one-line summary]
2. [Option B] — [one-line summary]
3. [Option C, if applicable]

**Decision:** [Which option was chosen and why — 2-3 sentences]

**Expected outcome:** [What should happen if this decision is correct — specific, measurable]
**Expected timeframe:** [When we'll know if it worked]
**Review date:** [Specific date — typically 30-90 days from decision]

**Confidence:** [HIGH / MEDIUM / LOW — how confident are you this is the right call?]
**Reversibility:** [Easy / Moderate / Hard — how easily can this be undone?]

**Pre-mortem (one line):** [The most likely way this decision fails]

---
```

### Logging Rules

- Log **strategic and foundation decisions** always — these are high-stakes, low-frequency
- Log **execution decisions** only when they're non-obvious or contentious — routine execution doesn't need tracking
- Never log without an expected outcome — "we'll see what happens" is not a loggable decision
- Always include a review date — decisions without review dates never get reviewed
- Keep entries concise — the journal's value is in volume and pattern, not individual entry depth

---

## Monthly Review Protocol

On the first of each month (or when the founder asks "review my decisions"):

### Step 1: Read the Journal

Read `outputs/strategy/decision-journal/JOURNAL.md`. Identify all entries with review dates in the past that haven't been scored yet.

### Step 2: Score Each Decision

For each unscored decision, append a review block:

```markdown
### Review: [YYYY-MM-DD]

**Outcome:** [What actually happened — factual, not interpretive]
**Score:** [RIGHT / WRONG / TOO EARLY / INSUFFICIENT DATA]
**Confidence calibration:** [Was confidence level accurate? Over/under-confident?]
**Surprise factor:** [Was the outcome expected, or did something unexpected drive it?]
**Lesson (one line):** [What would you do differently, or what does this confirm?]
```

### Scoring Criteria

| Score | Meaning | When to use |
|-------|---------|-------------|
| **RIGHT** | The expected outcome occurred within the expected timeframe | Decision logic was sound AND outcome confirmed |
| **WRONG** | A different outcome occurred, or the expected outcome didn't materialise | Decision logic was flawed OR assumptions were wrong |
| **TOO EARLY** | Not enough time has passed to judge | Push the review date forward 30 days |
| **INSUFFICIENT DATA** | Can't determine outcome because relevant data wasn't collected | Flag as a process failure — should have defined what to measure |

### Rules

- Score honestly — a RIGHT decision with a lucky outcome is still RIGHT (judge the process, not just the result)
- A WRONG decision with good reasoning is more valuable than a RIGHT decision with no reasoning — document WHY it was wrong
- INSUFFICIENT DATA is always a process failure — the lesson is "define measurement upfront"
- Never change the original entry — the review is an addendum, not an edit

---

## Pattern Extraction (after 10+ scored decisions)

When the journal has 10 or more scored decisions, run a pattern analysis:

### Step 1: Count the Basics

```
Total decisions logged: [N]
Scored: [N] (RIGHT: [N], WRONG: [N], TOO EARLY: [N], INSUFFICIENT DATA: [N])
Strategic batting average: [RIGHT / (RIGHT + WRONG)] × 100%
```

### Step 2: Slice by Dimension

| Dimension | Slice | RIGHT | WRONG | Pattern |
|-----------|-------|:-----:|:-----:|---------|
| **Layer** | Foundation | | | Which layer do you diagnose most accurately? |
| | Strategy | | | |
| | Execution | | | |
| **Framework** | DVF | | | Which framework produces the best outcomes? |
| | Rumelt | | | |
| | BML | | | |
| | Quantitative | | | |
| **Confidence** | HIGH | | | Are you well-calibrated? Over-confident? Under-confident? |
| | MEDIUM | | | |
| | LOW | | | |
| **Reversibility** | Easy | | | Do you take bigger risks on reversible decisions (as you should)? |
| | Moderate | | | |
| | Hard | | | |

### Step 3: Identify the Top 3 Patterns

Look for:
- **Layer bias:** Do you consistently get one layer right and another wrong? (Common: over-diagnosing Execution when the problem is Strategy)
- **Confidence miscalibration:** Are your HIGH-confidence calls right more often than MEDIUM? If not, you're over-confident. If HIGH is right 90%+ but MEDIUM is also right 80%+, you're under-confident on many calls.
- **Framework effectiveness:** Does one framework consistently lead to better outcomes? Use it more. Does one consistently underperform? Investigate why.
- **Reversibility courage:** Are you avoiding hard-to-reverse decisions? Solo founders often over-index on reversibility and miss high-value irreversible bets.

### Step 4: Update Strategic Priors

After pattern extraction, write a brief "strategic priors update" at the bottom of the journal:

```markdown
## Priors Update: [YYYY-MM]

**Batting average:** [X]% (N=XX scored decisions)
**Calibration:** [well-calibrated / over-confident / under-confident]
**Strongest layer:** [X] — trust your instincts here
**Weakest layer:** [X] — seek external input or run more experiments before committing
**Best framework:** [X] — default to this when uncertain
**Key lesson this month:** [one sentence]
```

---

## Integration with Main Skill

### When to Log (add to Step 4 output)

After every full-template recommendation (strategic and existential questions), append:

> *Decision logged to journal. Review date: [date]. To review past decisions: "review my decisions."*

For lightweight DVF triages, only log if the verdict is "Go" or "Kill" (not "Investigate further" — those aren't decisions yet).

### When to Review (add to Step 0 context gathering)

During Step 0 (Gather Context), always check:

1. Read `outputs/strategy/decision-journal/JOURNAL.md` for decisions related to the current question
2. Check for overdue reviews (review dates in the past)
3. If overdue reviews exist, note: "You have [N] decisions due for review. Want to score those first, or proceed with the new question?"

### When to Extract (suggest proactively)

After every 10th scored decision, suggest pattern extraction:
"You've scored [N] decisions. Want me to run a pattern analysis on your strategic track record?"

---

## Journal File Location

```
outputs/strategy/decision-journal/
├── JOURNAL.md          # All entries, chronological, append-only
└── PATTERNS.md         # Pattern extraction outputs (created after first extraction)
```

**JOURNAL.md is append-only.** Never delete or modify past entries. Reviews are addenda, not edits. This preserves the full decision trail including mistakes — mistakes are the most valuable entries.

---

## Calibration Targets

Based on superforecasting research (Tetlock) and the NRL accuracy tracker pattern:

| Metric | Poor | Acceptable | Good | Excellent |
|--------|:----:|:----------:|:----:|:---------:|
| Batting average | <50% | 50-65% | 65-75% | >75% |
| HIGH confidence accuracy | <60% | 60-75% | 75-85% | >85% |
| MEDIUM confidence accuracy | <40% | 40-55% | 55-65% | >65% |
| Insufficient data rate | >20% | 10-20% | 5-10% | <5% |

**The goal is not 100% accuracy** — it's calibrated confidence. A founder who is right 70% of the time AND knows which 70% they'll get right is more effective than one who is right 80% but can't distinguish high from low confidence calls.
