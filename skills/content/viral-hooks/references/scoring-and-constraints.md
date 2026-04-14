# Scoring System & Constraints

> Your goal: score each generated hook using the composite system below, then enforce the anti-pattern block list. Never present a hook that triggers a hard block.

## Composite Score (0-10)

| Dimension | Weight | Scale |
|-----------|:------:|-------|
| Psychology Match | 25% | 0-10: How well does the mechanism align with content + audience? |
| Curiosity Type | 15% | I-type=10, Neutral=5, D-type=0 |
| Specificity | 15% | Vague(2) → Precise(10). Numbers, timeframes, named outcomes score highest. |
| Self-Selection | 10% | Broad(2) → Strong filter(10). PledgeUP sweet spot: 3-4. |
| Platform Fit | 15% | ★★★=10, ★★=6, ★=3, not listed=1 |
| Arousal Valence | 10% | Must be ≥0. +2(awe/wonder)=10, +1(mild positive)=7, 0(neutral)=5 |
| Anti-Pattern Clear | 10% | Pass=10, Warning=5, Fail=0 |

Formula: Sum of (dimension score × weight). Round to 1 decimal.

## Hard Blocks (composite = 0, do not present)

If ANY of these are true, the hook is blocked regardless of other scores:

1. **Negative arousal** — anger, anxiety, panic, outrage, shame
2. **D-type curiosity** — deprivation/frustration-based gaps (PledgeUP only)
3. **Engagement bait** — "Comment YES", "Share if you agree", tag-a-friend demands
4. **Promise-delivery mismatch** — hook implies content that won't be delivered
5. **Commanding language** — "You must", "Stop doing", "You need to" without autonomy framing
6. **Surveillance framing** — positioning friends as monitors/trackers/police near "accountability"
7. **Shame hooks** — weaponising audience's prior failures ("You keep failing because...")
8. **Hustle language** — 10X, crush it, grind, hack, dominate, beast mode
9. **Guru positioning** — "I have the secret", elite knowledge gating, "what experts won't tell you"
10. **Generic superlatives** — "revolutionary", "game-changing", "life-changing" without evidence
11. **Clinical overreach** — implying app replaces therapy or medical advice

## LLM-Fatigued Pattern Block List

These specific templates are blocked because they have reached saturation-point fatigue and LLMs default to them:

- "Nobody is talking about X"
- "This feels illegal to know"
- "I'm going to say the thing nobody wants to hear"
- "Here's the truth about X that experts won't tell you"
- "Stop scrolling — this will change your life"
- "You're not ready for this conversation"
- "Unpopular opinion: [popular opinion]"
- "Hot take: [lukewarm take]"
- "POV: you just discovered [thing]"
- "[Topic] is broken. Here's why."

If a generated hook resembles any of these, regenerate using a different structural approach. The content idea can be the same; the framing must be novel.

## Platform-Specific Scoring Adjustments

Apply these modifiers AFTER the base composite score:

| Platform | Adjustments |
|----------|------------|
| **LinkedIn** | +2 professional identity hooks; -2 aggressive curiosity gaps (share-driven, clicks≠shares); dwell time is primary signal |
| **TikTok** | +2 visual novelty + arousal; 3-second gate is primary; first-grade reading for overlays |
| **Instagram** | +2 vulnerability + warm aesthetics; Reels penalise watermarks/heavy text; UGC > polished |
| **YouTube** | +2 curiosity + framework hooks; satisfaction surveys are ranking signal; promise must match content |
| **X** | +2 contrarian + data hooks; controversy drives comments not shares; brevity premium |
| **Newsletter** | +2 two-sided + data hooks; two-stage system (subject ≠ opener); no algorithm constraints |
| **Reddit** | +2 vulnerability + honest question; zero marketing speak; authenticity community-enforced |

## AU vs US Cultural Adjustments

Apply when geography is specified:

| Factor | AU | US |
|--------|:--:|:--:|
| Aspirational framing ("rise and grind") | **-3** | +1 |
| Self-deprecation | **+2** | 0 |
| Direct authority claims | **-2** | +1 |
| Understatement | **+2** | -1 |
| Mate/friend language | **+2** | 0 (use "friend") |

**Rule:** For AU, default to understatement. Check all hooks for Tall Poppy violations (self-elevating language that claims superiority or special status). Self-deprecating ads enhance brand trust in AU (Kale 2024, 6 experiments).

## Design Constraints (from peer review)

These are architectural constraints for the generation process:

1. **Arousal valence constraint:** Only positive high-arousal (awe, wonder, pleasant surprise). Anger/anxiety incompatible with PledgeUP brand even though they drive sharing.
2. **Clicks vs shares antagonism:** Curiosity gaps increase clicks BUT decrease shares (PKM activation). Score differently per platform — LinkedIn/X optimise for shares; TikTok/YouTube optimise for view-time.
3. **I-type vs D-type:** Score I-type (discovery) curiosity higher than D-type (deprivation). I-type produces positive affect; D-type produces frustration and trust erosion.
4. **LLM-template variation:** Never repeat the same hook format within a 5-hook batch. Include a positive novelty mechanism, not just pattern avoidance.
5. **Identity-before-difficulty:** If the hook mentions stakes/difficulty, establish identity congruence first (Oyserman — difficulty signals importance when identity-congruent, impossibility when incongruent).
6. **Calibration phase:** Scoring weights are theoretically grounded but empirically uncalibrated. First 3 months = calibration. Flag this when users ask about score reliability.

## Evidence Traceability

Key scoring decisions are grounded in these convergence map claims:

| Decision | Evidence |
|----------|---------|
| I-type > D-type curiosity | Claim 1.10 (Litman & Jimerson 2004, 5+ replications) |
| Clicks ≠ shares for curiosity | Claim 1.11 (JAMS, β=-0.868 path) |
| Social proof demoted | Claim 1.14 (89-RCT meta-analysis, CONTESTED) |
| Gain framing preferred | Claim 1.3 (meta-analytic, r=0.03-0.04) |
| Reactance from commands | Claim 3.1 (3-source HIGH) |
| Two-sided messaging works | Claim 3.2 (meta-analytic, HIGH) |
| AU Tall Poppy | Claim 3.4 (Kale 2024, 6 experiments, HIGH) |
| No wear-in period | Claim 4.1 (Meta data, (N+1)^-0.43) |
| Clickbait inferior | Claim 5.1 (CHI 2021 + JAMS, HIGH) |
| Trust damage generalises | Claim 5.2 (Darke & Ritchie, MEDIUM-HIGH) |
| EPPM avoidance | Claim 5.3 (MEDIUM-HIGH) |
