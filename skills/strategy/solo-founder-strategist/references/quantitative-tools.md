# Quantitative Tools Reference

> Your goal: run the specific financial calculation the founder needs using the formulas and benchmarks below. Output ranges (P25/P50/P75), not point estimates. Flag which stage-gate applies (pre-launch estimate vs post-launch measurement). All benchmark data is from RevenueCat 2024-2026 (115k+ apps) unless noted — treat as single-dataset benchmarks, not multi-source certainties.

---

## Formula Quick Reference

### Stage Gates

| Formula | Pre-Launch | Post-Launch | Notes |
|---------|:----------:|:-----------:|-------|
| Net Proceeds (NPY) | ✓ (known inputs) | ✓ | Apple/Google policies are contractual |
| Contribution Margin | ✓ (estimate costs) | ✓ | Refine as real costs emerge |
| Break-Even Subscribers | ✓ (estimate CM) | ✓ | Updates as CM is measured |
| Payback Period | Estimate only | ✓ (measure) | PRIMARY metric — prefer over LTV:CAC |
| Default Alive/Dead | ✓ (with estimates) | ✓ | Run monthly from launch |
| LTV | Do not use | After 12+ months | Requires observed renewal data |
| LTV:CAC Ratio | Do not use | After 12+ months | B2B SaaS origin — LOW confidence for consumer apps |
| K-Factor | Estimate from beta | ✓ (measure) | Critical for apps with invite mechanics |
| Churn Rate | Do not use | After 3+ months, 50+ subs | Small samples create wild swings |

---

## 1. Net Proceeds per Subscriber-Year (NPY)

**Formula:** `NPY = Price × (1 - Platform Fee) × (1 - Refund Rate)`

**Inputs:**
| Input | PledgeUP Value | Source |
|-------|---------------|--------|
| Annual price | $59.99 | Set |
| Platform fee (iOS SBP) | 15% | Apple policy (<$1M revenue) |
| Platform fee (iOS standard) | 30% | Apple policy (>$1M) |
| Platform fee (Google Play) | 15% | Google policy (first $1M) |
| Refund rate | 3-4% | Source B benchmark |

**PledgeUP calculation:** $59.99 × 0.85 × 0.97 = **$49.44** (SBP + 3% refunds)
**Stress test (30% fee):** $59.99 × 0.70 × 0.97 = **$40.73**

**Guard rails:** If platform fee input <10% or >30%, flag as implausible. If refund rate >10%, flag — investigate cause before modelling.

---

## 2. Contribution Margin (CM)

**Formula:** `CM = NPY - Variable Costs per Subscriber`

**Variable cost components for PledgeUP:**
| Cost | Estimate | Source |
|------|---------|--------|
| Payment processing (beyond store) | $0 | Included in platform fee |
| AI inference (Claude API) | $1.20-19.20/yr | Source E: $0.10-1.60/mo × 12 |
| Customer support time | $5-50/yr | Source E: 0.05-0.5 hrs × $100/hr |
| Server/infrastructure | $1-5/yr | Supabase pricing |

**PledgeUP CM estimate:** $49.44 - $7.40 (mid-range costs) = **~$42/yr ($3.50/mo)**

**Y1→Y2 margin improvement:** If you graduate past SBP ($1M+), platform fee rises to 30% BUT renewal subscribers have zero re-acquisition cost. Net effect: CM typically improves 10-20pp in Year 2.

---

## 3. Payback Period (**PRIMARY METRIC**)

**Formula:** `Payback (months) = CAC / CM per month`

**Why this, not LTV:CAC:** Rachitsky survey of 16 growth experts (including Andrew Chen, Casey Winters): "Startups should focus on payback periods because accurately calculating LTV for an early-stage company is highly suspect." (HIGH confidence, 3-source convergence)

**Consumer app thresholds:**
| Rating | Payback | Source |
|--------|---------|--------|
| Great | <1 month | Rachitsky |
| Good | <6 months | Rachitsky |
| Acceptable | <12 months | Rachitsky |
| Concerning | 12-18 months | Bessemer |
| Unsustainable | >18 months | Multiple |

**Solo-founder "Time Payback":** `Payback_hours = Hours spent acquiring / (CM_month / hourly rate)` — measures when an acquisition channel funds your own time investment.

**PledgeUP at $300 organic CAC:** $300 / $3.50/mo = **85.7 months** — illustrates that acquisition efficiency (subscribers per hour of effort) is the critical lever, not product economics.

**PledgeUP at K=0.6 adjusted CAC:** $300 / (1 + 0.6) = $187.50 effective CAC → $187.50 / $3.50 = **53.6 months** — K-factor materially changes the equation.

---

## 4. K-Factor / Viral Coefficient

**Formula:** `K = Average Invites per User × Invite Conversion Rate`
**Effective CAC:** `eCAC = Paid CAC / (1 + K)`

**Thresholds:**
| K value | Meaning |
|---------|---------|
| >1.0 | Viral — each user brings >1 new user |
| 0.5-1.0 | Strong amplification |
| 0.1-0.5 | Moderate — reduces CAC meaningfully |
| <0.1 | Negligible viral effect |

**PledgeUP structural advantage:** Friend-invite mechanic is core to the product (challenges require friends). If 3 invites/user × 20% conversion = K=0.6, that's a 37.5% CAC reduction built into the product, not bolted on.

**Stage gate:** Estimate from beta behaviour; measure post-launch with invite tracking.

---

## 5. Break-Even Subscribers

**Formula:** `BES = (Annual Fixed Costs) / CM per Subscriber`

**Two milestones:**
| Milestone | Formula | PledgeUP Estimate |
|-----------|---------|-------------------|
| Business-only | (Server + tools + fees) / CM | ~$1,300 / $42 = **31 subs** |
| Ramen profitability | (Living expenses + business) / CM | ~$37,300 / $42 = **888 subs** |

**Reality check:** Only 17% of subscription apps reach $1K MRR (RevenueCat 2024). Median revenue at 12 months is ~$50/month. PledgeUP needs ~$3,100/month for ramen profitability — this is approximately Q90 performance (top 10%).

---

## 6. Default Alive or Default Dead

**Formula:** `Months to Profitability = ln(Monthly Expenses / Current MRR) / ln(1 + Monthly Growth Rate)`

**Compare to:** Remaining runway (cash / monthly burn) or time horizon.

If Months to Profitability > Runway → **Default Dead**. Action: cut expenses, increase growth rate, or both. The "fatal pinch" (Paul Graham) = default dead + slow growth + not enough time to fix. Identify early — early worry is cheap, late worry is terminal.

**Guard rails:** If MRR = 0, formula is undefined — use break-even analysis instead. If growth rate ≤ 0, you are default dead by definition regardless of runway.

---

## 7. Benchmark Reference Tables

### Churn & Retention (⚑ single-dataset: RevenueCat 2024-2026, 115k+ apps)

**Consumer monthly churn thresholds (MEDIUM confidence):**
| Rating | Monthly Churn | Annual Equivalent |
|--------|:------------:|:-----------------:|
| Great | <2% | <21% |
| Good | 3-5% | 31-46% |
| Median | 5-7% | 46-60% |
| Poor | >8% | >63% |

**⚠️ Compounding rule:** Annual churn = `1 - (1 - monthly)^12`, NOT monthly × 12. At 5% monthly: correct = 46%, naive = 60% (14pp error). At 10%: correct = 72%, naive = 120% (impossible).

**Annual plan Y1 retention (⚑RC):**
| Scenario | Value | Source |
|----------|:-----:|--------|
| Pessimistic (P25) | 17% | RevenueCat all-category |
| Base (P50) | 28-35% | RevenueCat all-category to H&F blend |
| Optimistic (P75/H&F) | 43-44% | RevenueCat H&F / upper quartile |

**First-term churn:** ~25% is "good" for both monthly and annual (Verna, MEDIUM — independent from RC). Bimodal cancellation: 50% cancel immediately ("so I don't forget"), 50% cancel in final week. Early cancellers are recoverable (target 20% recovery).

**Involuntary churn:** 14-31% of cancellations (App Store 14%, Google Play 31%). ~40% of annual first-term churn is involuntary (Verna). Recover at least 50% through dunning/retry. (HIGH confidence — 2 independent streams)

### Conversion (⚑RC)

| Metric | Median | Top Quartile | Source |
|--------|:------:|:------------:|--------|
| D35 download-to-paid (global) | 2.0% | >4.5% | RC 2026 |
| D35 download-to-paid (H&F) | 2.9% | >6.2% | RC 2026 |
| D35 hard paywall | 10.7% | >20.0% | RC 2026 |
| Trial-to-paid (H&F) | 37.7% | >51.4% | RC 2026 |
| Trial ≤4 days | 25.5% | — | RC 2026 |
| Trial 17-32 days | 42.5% | — | RC 2026 |

**Day 0 dominance:** 82% of H&F trial starts happen Day 0. 55.4% of 3-day trials cancelled Day 0 (up from 51% prior year). First session = conversion moment.

### Revenue Milestones (⚑RC 2024)

| Milestone | Hit Rate | Median Time |
|-----------|:--------:|:-----------:|
| $1K MRR | 17% of apps | 65 days |
| $2.5K MRR | 59% of $1K apps | — |
| $5K MRR | 60% of $2.5K apps | 120 days total |
| Median 12-month revenue | $50/month | — |
| Q75 | $223/month | — |
| Q90 | $971/month | — |
| Q95 | $2,352/month | — |

H&F outperforms all categories at every revenue percentile.

### Comparable Apps

| App | Revenue | Model | Relevance |
|-----|---------|-------|-----------|
| Beeminder | $42K/month | Stakes-based commitment | HIGH — validates stakes mechanic |
| stickK | — | Real-money stakes | HIGH — stakes increase success 3x |
| Fabulous | $70K/month (US iOS) | $60/yr subscription | HIGH — comparable price + category |
| HabitKit | $3K→$10K MRR | Organic-first indie | HIGH — solo-founder trajectory |
| Habitica | $5.2M ARR | Gamified habits, 4M users | MEDIUM — different mechanic |
| Noom | ~$1B ARR | $17-70/month coaching | LOW — funded, different scale |

---

## 8. Scenario Modelling

### Five Variables Ranked by Impact (HIGH confidence)

1. **Churn rate** — dominates everything; 2pp change can double LTV
2. **Download-to-paid conversion** — 8.4x difference top-to-bottom quartile
3. **ARPU** — linear effect
4. **CAC** — directly affects payback
5. **Organic growth rate** — compounds but slow to change

### Three-Scenario Template

For any calculation, output three scenarios using these benchmark anchors:

| Variable | Pessimistic (P25) | Base (P50) | Optimistic (P75) |
|----------|:-----------------:|:----------:|:-----------------:|
| Y1 annual retention | 17% | 28-35% | 43% |
| D35 conversion (freemium) | 1.0% | 2.0-2.9% | 6.2% |
| Trial-to-paid | 25% | 38% | 51% |
| Monthly churn | 8% | 5-7% | 3% |

### Pre-Launch Estimation Rules

- **Discount beta metrics 20-30%** — early adopters convert/retain at 30-50% higher than steady state (MEDIUM-HIGH)
- **Use reference class forecasting** (Kahneman/Tetlock) — position your project within RevenueCat benchmark distributions rather than trusting your own projections (HIGH)
- **Statistical reliability:** Need 100+ trial starts, 50+ subs for 3+ months, 1,000+ users per A/B variant before trusting the data
- **Kill triggers:** Month-1 retention <20% → pivot; free-to-paid <1% → reassess; CAC >2x estimate → shift channels; founder hours >60/week → automate/pause

---

## 9. Common Mistakes Checklist

Run this before presenting any quantitative recommendation:

- [ ] Using gross revenue instead of net proceeds (15-30% error)
- [ ] Applying B2B SaaS benchmarks to consumer apps (6-8x churn mismatch)
- [ ] Computing annual churn as monthly × 12 (use compounding formula)
- [ ] Treating LTV:CAC 3:1 as universal (B2B origin, LOW for consumer)
- [ ] Assuming organic CAC = $0 (founder time has opportunity cost)
- [ ] Not stage-gating formulas (LTV is meaningless pre-launch)
- [ ] Trusting beta user metrics without early-adopter discount
- [ ] Using 30% platform fee when SBP (15%) applies
- [ ] Ignoring involuntary churn (14-31% is operationally recoverable)
- [ ] Premature scaling — spending on growth with bad unit economics
- [ ] Conflating "cancelled auto-renew" with "churned" (model separately)
- [ ] Ignoring K-factor for apps with structural invite mechanics

---

## 10. Currency & Regional Notes

- RevenueCat benchmarks are USD-denominated. For AU modelling, convert at current rate.
- AUD $59.99 ≈ USD ~$39 at current PPP — a hidden ~33% premium for AU users relative to USD purchasing power. Monitor conversion rate by geography.
- Australian GST (10%) applies to digital subscriptions. Apple/Google handle collection and remittance — already factored into platform fee split.
- AU Facebook users click 22 ads/month (vs global 12). TikTok: 42hrs 13min/month. Higher engagement but culturally selective.
