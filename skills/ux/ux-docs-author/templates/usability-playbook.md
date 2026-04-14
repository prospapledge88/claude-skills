# Usability Testing Playbook

## Purpose
Standardize how PledgeUp conducts usability research: study planning, recruitment, facilitation, analysis, and reporting. Enables consistent, actionable insights.

## Audience
- UX researchers
- Product managers
- Designers running lightweight tests
- AI agents synthesizing research

## Inputs Required
- Research question or hypothesis
- Target user segment
- Prototype or build to test
- Available time and budget

---

# PledgeUp Usability Testing Playbook

**Last Updated:** [[PLACEHOLDER: YYYY-MM-DD]]  
**Research Lead:** [[PLACEHOLDER: Name]]

---

## 1. Study Types

| Type | When to Use | Participants | Duration | Tools |
|------|-------------|--------------|----------|-------|
| **Moderated Remote** | Exploratory, complex flows | 5-8 | 45-60 min | Zoom, Lookback |
| **Unmoderated Remote** | Validation, quick feedback | 8-15 | 10-20 min | Maze, UserTesting |
| **In-Person** | Physical context matters | 5-8 | 60-90 min | Lab/field |
| **Guerrilla** | Quick pulse, low stakes | 5-10 | 5-10 min | Coffee shop, events |
| **A/B Testing** | Quantitative comparison | 100+ per variant | Ongoing | PostHog, Amplitude |

---

## 2. Recruitment

### 2.1 Screener Template

**Study:** [[PLACEHOLDER: Study name]]  
**Target:** [[PLACEHOLDER: e.g., "Habit-trackers aged 25-40"]]

#### Screening Questions

1. **Age:** What is your age?
   - Under 18 → Disqualify
   - 18-24 → [[PLACEHOLDER: Accept/Quota]]
   - 25-34 → Accept
   - 35-44 → Accept
   - 45+ → [[PLACEHOLDER: Accept/Quota]]

2. **Smartphone Usage:** What type of smartphone do you primarily use?
   - iPhone → Accept
   - Android → [[PLACEHOLDER: Accept/Quota]]
   - Other/None → Disqualify

3. **Habit Tracking Experience:** Have you used any habit tracking or accountability apps in the past 12 months?
   - Yes, regularly (weekly+) → Accept (Priority)
   - Yes, occasionally → Accept
   - No → [[PLACEHOLDER: Accept/Disqualify based on study]]

4. **Financial Stakes:** Would you be comfortable putting money on the line to achieve a goal?
   - Yes, I've done this before → Accept (Priority)
   - Yes, I'd consider it → Accept
   - No, never → [[PLACEHOLDER: Accept/Disqualify based on study]]

5. **Availability:** Are you available for a [duration] session between [dates]?
   - Yes → Continue
   - No → Waitlist

6. **Tech Comfort:** How comfortable are you trying new mobile apps?
   - Very comfortable → Accept
   - Somewhat comfortable → Accept
   - Not comfortable → Disqualify

#### Disqualification Criteria
- Works in UX/product/market research
- Works for a competitor
- Participated in research in past 3 months

### 2.2 Recruitment Channels

| Channel | Best For | Lead Time | Cost |
|---------|----------|-----------|------|
| User database | Existing users | 3-5 days | Free |
| Social media | Broad reach | 5-7 days | $0-500 |
| User Interviews | Quick recruitment | 1-3 days | $50-100/participant |
| Respondent.io | Specific segments | 3-5 days | $75-150/participant |
| Friends & family | Guerrilla tests | Same day | Free |

---

## 3. Test Plan Template

### Study Overview

| Field | Value |
|-------|-------|
| **Study Name** | [[PLACEHOLDER]] |
| **Research Question** | [[PLACEHOLDER: What do we want to learn?]] |
| **Hypothesis** | [[PLACEHOLDER: What do we expect to find?]] |
| **Study Type** | [[PLACEHOLDER: Moderated/Unmoderated]] |
| **Participants** | [[PLACEHOLDER: Number and profile]] |
| **Dates** | [[PLACEHOLDER: Start - End]] |
| **Owner** | [[PLACEHOLDER: Researcher name]] |

### Success Metrics

| Metric | Target | Measurement |
|--------|--------|-------------|
| Task completion rate | [[PLACEHOLDER: e.g., >80%]] | % completing without help |
| Time on task | [[PLACEHOLDER: e.g., <3 min]] | Average duration |
| Error rate | [[PLACEHOLDER: e.g., <20%]] | % with errors |
| Satisfaction (SEQ) | [[PLACEHOLDER: e.g., >5/7]] | Post-task rating |
| SUS Score | [[PLACEHOLDER: e.g., >68]] | System Usability Scale |

### Materials Needed
- [ ] Prototype/build access
- [ ] Screener finalized
- [ ] Consent form
- [ ] Task script
- [ ] Note-taking template
- [ ] Incentive plan

---

## 4. Task Scripts for PledgeUp

### Task 1: Create Your First Challenge

**Scenario:** You've decided to build a daily meditation habit. You want to commit to 10 minutes every morning for the next 30 days, and you're willing to put $25 on the line to stay accountable.

**Task:** Using this app, create a meditation challenge with these parameters.

**Success Criteria:**
- Selects meditation/mindfulness category
- Sets daily frequency
- Sets $25 pledge
- Completes challenge creation

**Probing Questions:**
- What did you expect to happen when you tapped [X]?
- Was anything confusing about setting up the pledge?
- How did you feel about inviting witnesses?

---

### Task 2: Complete a Daily Check-in

**Scenario:** It's day 3 of your meditation challenge. You just finished your morning session and need to log it in the app.

**Task:** Submit your daily check-in with proof that you completed your meditation.

**Success Criteria:**
- Finds check-in prompt
- Captures/uploads proof
- Submits successfully

**Probing Questions:**
- How did you decide what to submit as proof?
- Was the process faster or slower than expected?
- What would you do if you couldn't take a photo?

---

### Task 3: Respond to a Witness Request

**Scenario:** Your friend Jordan invited you to be their witness for a running challenge. You've received a notification.

**Task:** Accept Jordan's invitation and understand what being a witness means.

**Success Criteria:**
- Finds notification or invite
- Reviews witness responsibilities
- Accepts invitation

**Probing Questions:**
- What do you understand your role to be?
- How do you feel about this responsibility?
- Would you feel comfortable flagging a friend's check-in?

---

### Task 4: Review and React to a Friend's Check-in

**Scenario:** You're a witness for your friend's challenge. They just submitted their proof for today.

**Task:** Review their check-in and respond to it.

**Success Criteria:**
- Navigates to feed or notifications
- Views friend's proof
- Adds reaction or comment

**Probing Questions:**
- How did you feel seeing their progress?
- Was there anything you wanted to do that you couldn't?

---

### Task 5: Handle a Disputed Check-in

**Scenario:** You submitted your check-in yesterday, but your witness flagged it as unclear. You need to resolve this.

**Task:** Find the dispute notification and respond to it.

**Success Criteria:**
- Finds dispute notification
- Understands what was flagged
- Submits response or additional proof

**Probing Questions:**
- How did it feel to have your check-in flagged?
- Was the process fair and clear?
- What would make this situation feel better?

---

## 5. Note-Taking Template

### Session Info
| Field | Value |
|-------|-------|
| Participant ID | P[[PLACEHOLDER]] |
| Date/Time | [[PLACEHOLDER]] |
| Facilitator | [[PLACEHOLDER]] |
| Observer(s) | [[PLACEHOLDER]] |

### Task-by-Task Notes

#### Task 1: [[Task Name]]

| Aspect | Notes |
|--------|-------|
| **Completion** | ✅ / ❌ / Partial |
| **Time** | [[PLACEHOLDER]] |
| **Path Taken** | [[PLACEHOLDER: Steps they took]] |
| **Errors** | [[PLACEHOLDER: Mistakes, confusion points]] |
| **Quotes** | "[[PLACEHOLDER: Verbatim quotes]]" |
| **Emotions** | [[PLACEHOLDER: Observed or stated]] |

*(Repeat for each task)*

### Overall Impressions
- **Top positives:** [[PLACEHOLDER]]
- **Top pain points:** [[PLACEHOLDER]]
- **Surprise findings:** [[PLACEHOLDER]]

---

## 6. Findings Synthesis Format

### Executive Summary
[[PLACEHOLDER: 2-3 sentence overview of key findings]]

### Key Findings

#### Finding 1: [[PLACEHOLDER: Title]]
- **Severity:** Critical / Major / Minor
- **Evidence:** [[PLACEHOLDER: Quote or data point]]
- **Impact:** [[PLACEHOLDER: Who affected, how often]]
- **Recommendation:** [[PLACEHOLDER: Proposed fix]]
- **Effort:** High / Medium / Low

*(Repeat for each finding)*

### Metrics Summary

| Metric | Result | Target | Status |
|--------|--------|--------|--------|
| Task completion | [[PLACEHOLDER]] | [[PLACEHOLDER]] | ✅ / ⚠️ / ❌ |
| Time on task | [[PLACEHOLDER]] | [[PLACEHOLDER]] | [[PLACEHOLDER]] |
| Satisfaction | [[PLACEHOLDER]] | [[PLACEHOLDER]] | [[PLACEHOLDER]] |

### Recommended Actions

| Priority | Action | Owner | Due |
|----------|--------|-------|-----|
| P0 | [[PLACEHOLDER]] | [[PLACEHOLDER]] | [[PLACEHOLDER]] |
| P1 | [[PLACEHOLDER]] | [[PLACEHOLDER]] | [[PLACEHOLDER]] |
| P2 | [[PLACEHOLDER]] | [[PLACEHOLDER]] | [[PLACEHOLDER]] |

---

## 7. Severity Rating Model

| Severity | Definition | Action |
|----------|------------|--------|
| **Critical** | Prevents task completion; affects most users | Fix before launch |
| **Major** | Significant difficulty; workarounds exist | Fix in next sprint |
| **Minor** | Annoyance; doesn't prevent completion | Add to backlog |
| **Enhancement** | Opportunity, not a problem | Evaluate ROI |

### Severity Matrix

| Frequency → | Rare | Occasional | Frequent |
|-------------|------|------------|----------|
| **High Impact** | Major | Critical | Critical |
| **Medium Impact** | Minor | Major | Major |
| **Low Impact** | Enhancement | Minor | Minor |

---

## Agent Instructions

When synthesizing research:
- Extract verbatim quotes as evidence
- Map findings to severity model
- Format recommendations as actionable tickets
- Preserve participant anonymity (use P1, P2, etc.)
- Cross-reference with existing journey maps

---

## Review Checklist
- [ ] Study type matches research question
- [ ] Screener targets right participants
- [ ] Tasks are realistic scenarios
- [ ] Success metrics are defined
- [ ] Note-taking template covers all tasks
- [ ] Severity model applied consistently
- [ ] Recommendations are actionable

---

## Change Log
| Date | Author | Summary |
|------|--------|---------|
| [[PLACEHOLDER: YYYY-MM-DD]] | [[PLACEHOLDER: Author]] | Initial creation |
