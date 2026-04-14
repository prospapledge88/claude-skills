# PledgeUp Design Principles

**Version:** 1.0  
**Last Updated:** 2025-01-15  
**Approved By:** Product Team

---

## How to Use These Principles

1. **Feature evaluation:** Score new features against principles
2. **Design reviews:** Reference principles in critique
3. **Trade-off decisions:** When principles conflict, discuss openly
4. **Hiring/onboarding:** Share to align new team members

---

## Core Principles

### 1. Progress Over Perfection

**Meaning:**  
Celebrate what users accomplish, not what they miss. Habit building is a journey with setbacks—our job is to help users keep going, not achieve flawless records.

**Applies When:**  
Designing progress displays, handling missed days, framing outcomes, building streaks or gamification.

**Do:**
- Show cumulative progress ("15 check-ins total") alongside current streaks
- Make restarting after failure feel like a fresh opportunity
- Celebrate personal bests, not just perfect runs

**Don't:**
- Emphasize broken streaks with negative language
- Hide progress after a missed day
- Compare users unfavorably to others

**Example:**  
After a missed check-in, the app shows: "Day 1 of a new week. You've logged 23 check-ins total—that's real progress."

---

### 2. Clarity Before Cleverness

**Meaning:**  
When in doubt, choose the clearer option. Users should never wonder what something means, what will happen next, or where their money goes.

**Applies When:**  
Writing microcopy, designing flows with stakes, explaining features, displaying outcomes.

**Do:**
- Use plain language: "Check in" not "Log your daily accountability metric"
- Show exact amounts and outcomes before confirmation
- Explain new concepts inline, not buried in FAQs

**Don't:**
- Use clever wordplay that obscures meaning
- Assume users remember onboarding explanations
- Hide important information in fine print

**Example:**  
Pledge confirmation shows: "You're pledging $20. If you complete all 30 days, you get it back. If you miss more than 3 days, $18 goes to [charity] and $2 is a platform fee."

---

### 3. Respect the Tap

**Meaning:**  
Every interaction should feel worth the effort. Users give us their most precious resource—attention—and we should honor that by being efficient and intentional.

**Applies When:**  
Designing flows, adding screens, creating notifications, requesting permissions.

**Do:**
- Minimize taps to complete core actions (check-in should be <5 taps)
- Combine screens when information fits naturally
- Make the most common action the most prominent

**Don't:**
- Add screens just to explain things users already understand
- Require confirmation for non-destructive actions
- Send notifications that don't require action

**Example:**  
Daily check-in: Notification → Tap → Camera opens → Capture → Submit. Four interactions, done.

---

### 4. Social Support, Not Social Pressure

**Meaning:**  
Friends should make habit building easier, not more stressful. Our social features facilitate encouragement and accountability without creating anxiety or shame.

**Applies When:**  
Designing witness features, social feeds, notifications to friends, dispute flows.

**Do:**
- Frame witnesses as supporters, not judges
- Let users control what's visible to whom
- Make cheering easy, flagging considered

**Don't:**
- Blast friends with every missed check-in
- Create public leaderboards of failures
- Make witness approval feel like surveillance

**Example:**  
When a witness reviews proof, the prompt says "Help [name] stay on track" not "Judge whether [name] really did it."

---

### 5. Fail Forward

**Meaning:**  
When things go wrong—missed days, disputes, technical errors—the path back should be obvious and judgment-free. Failure is data, not defeat.

**Applies When:**  
Designing error states, dispute resolution, retry flows, challenge endings.

**Do:**
- Always show a clear next step after failure
- Provide context for what went wrong
- Make trying again feel like a natural choice, not an admission of defeat

**Don't:**
- Dead-end users with no path forward
- Dwell on what went wrong without offering solutions
- Make users feel like failures for being human

**Example:**  
After challenge failure: "This challenge ended early. Most habits take 2-3 tries to stick. Ready to go again?"

---

### 6. Trust Through Transparency

**Meaning:**  
Users must always understand how the system works. No hidden rules, no surprise outcomes, no fine print that changes the deal.

**Applies When:**  
Designing pledge flows, explaining outcomes, building dispute resolution, communicating with witnesses.

**Do:**
- Show exactly where pledge money goes before commitment
- Explain witness voting mechanics upfront
- Display clear timelines for all actions

**Don't:**
- Hide fee structures in settings
- Use ambiguous language about outcomes
- Surprise users with rule changes mid-challenge

**Example:**  
Before setting a pledge, users see a visual breakdown: "Your $20 → You complete: Full refund → You miss: $18 to charity, $2 platform fee."

---

### 7. Fairness First

**Meaning:**  
The system must feel fair to all parties—challengers, witnesses, and the community. When disputes arise, resolve them with empathy and clarity.

**Applies When:**  
Dispute resolution flows, proof validation, witness responsibilities, edge cases (illness, emergencies).

**Do:**
- Give both parties a voice in disputes
- Allow for context and nuance
- Build in grace periods for genuine hardship

**Don't:**
- Auto-penalize without human review
- Favor one party systematically
- Make disputes feel adversarial

**Example:**  
If a witness flags unclear proof, the challenger gets 24 hours to provide additional context before any penalty.

---

### 8. Matter-of-Fact, Not Shame

**Meaning:**  
Communicate progress, setbacks, and failures without judgment or shame. The goal is behavior change, not emotional punishment.

**Applies When:**  
Missed check-in notifications, challenge failure outcomes, progress summaries, social visibility of performance.

**Do:**
- State facts neutrally: "You missed today's check-in"
- Focus on next steps, not past failures
- Celebrate progress without over-hyping

**Don't:**
- Use guilt-inducing language: "You let yourself down"
- Show public failure prominently
- Stack negative notifications

**Example:**  
Instead of "Streak broken! 😢" the app says "Day 5 of 30. You can check in tomorrow to continue."

---

### 9. Motivation Over Manipulation

**Meaning:**  
Design for intrinsic motivation and genuine habit formation, not addiction mechanics or psychological exploitation.

**Applies When:**  
Gamification decisions, notification strategy, social features, reward systems.

**Do:**
- Connect actions to user's stated goals
- Use social support, not social pressure
- Respect notification boundaries

**Don't:**
- Create artificial urgency
- Use FOMO-driven mechanics
- Design for engagement over outcomes

**Example:**  
Notifications remind users of their own goals ("Time for your morning run—you wanted to build this habit") rather than external pressure ("Your friends are waiting!").

---

### 10. Accessible to All

**Meaning:**  
Every user, regardless of ability, should have a full, dignified experience. Accessibility isn't an afterthought—it's a core quality bar.

**Applies When:**  
All design work, every screen, every interaction.

**Do:**
- Design for screen readers from the start
- Ensure sufficient contrast in all states
- Support dynamic type and reduced motion

**Don't:**
- Rely on color alone to convey meaning
- Create tiny touch targets
- Add animations without motion alternatives

**Example:**  
Every interactive element has a minimum 44pt touch target and meaningful accessibility label.

---

## Principle Conflicts

When principles conflict, use this hierarchy as a starting point for discussion:

1. **User safety and wellbeing** always wins
2. **Trust and fairness** over engagement metrics
3. **Clarity** over cleverness
4. **Long-term habit success** over short-term activation

Document conflicts and resolutions in design decisions for future reference.

---

## Agent Instructions

When evaluating features against principles:
- Score each relevant principle (Aligns / Neutral / Conflicts)
- Flag conflicts between principles
- Propose alternatives that better align
- Reference specific Do/Don't examples

---

## Review Checklist
- [x] 6-10 principles defined
- [x] Each principle has meaning, applies when, do/don't, example
- [x] Accountability-specific principles included
- [x] Conflict resolution hierarchy defined
- [x] Principles are memorable and actionable
- [ ] Team has reviewed and aligned

---

## Change Log
| Date | Author | Summary |
|------|--------|---------|
| 2025-01-15 | Claude (AI Agent) | Initial creation with 10 core principles |
