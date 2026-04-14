# Journey Maps and User Flows

## Purpose
Document the end-to-end user experience across key journeys, identifying emotions, pain points, and opportunities at each stage.

## Audience
- Product managers
- UX designers
- Engineers planning features
- AI agents auditing user experience

## Inputs Required
- User research insights
- Analytics funnel data
- Support ticket themes
- Current app flow screenshots/recordings

---

# [[PLACEHOLDER: Journey Name]]

**User Type:** [[PLACEHOLDER: Persona reference]]  
**Last Updated:** [[PLACEHOLDER: YYYY-MM-DD]]  
**Data Sources:** [[PLACEHOLDER: e.g., "User interviews, analytics, heatmaps"]]

---

## Journey Stage Map

| Stage | User Goal | Actions | Touchpoints | Emotions | Pain Points | Opportunities |
|-------|-----------|---------|-------------|----------|-------------|---------------|
| **Awareness** | [[PLACEHOLDER]] | [[PLACEHOLDER]] | [[PLACEHOLDER]] | [[PLACEHOLDER]] | [[PLACEHOLDER]] | [[PLACEHOLDER]] |
| **Consideration** | [[PLACEHOLDER]] | [[PLACEHOLDER]] | [[PLACEHOLDER]] | [[PLACEHOLDER]] | [[PLACEHOLDER]] | [[PLACEHOLDER]] |
| **Onboarding** | [[PLACEHOLDER]] | [[PLACEHOLDER]] | [[PLACEHOLDER]] | [[PLACEHOLDER]] | [[PLACEHOLDER]] | [[PLACEHOLDER]] |
| **First Value** | [[PLACEHOLDER]] | [[PLACEHOLDER]] | [[PLACEHOLDER]] | [[PLACEHOLDER]] | [[PLACEHOLDER]] | [[PLACEHOLDER]] |
| **Habit Loop** | [[PLACEHOLDER]] | [[PLACEHOLDER]] | [[PLACEHOLDER]] | [[PLACEHOLDER]] | [[PLACEHOLDER]] | [[PLACEHOLDER]] |
| **Retention** | [[PLACEHOLDER]] | [[PLACEHOLDER]] | [[PLACEHOLDER]] | [[PLACEHOLDER]] | [[PLACEHOLDER]] | [[PLACEHOLDER]] |
| **Advocacy** | [[PLACEHOLDER]] | [[PLACEHOLDER]] | [[PLACEHOLDER]] | [[PLACEHOLDER]] | [[PLACEHOLDER]] | [[PLACEHOLDER]] |

---

## Key Flows

### Flow 1: Onboarding → First Challenge

**Goal:** New user creates and starts their first challenge within first session.

**Flow Spec (Plain Text):**
1. User downloads app → Welcome screen
2. User taps "Get Started" → Account creation (email/social)
3. User completes profile → Name, avatar (optional)
4. User sees challenge intro → Explains concept
5. User taps "Create Challenge" → Challenge builder
6. User selects habit type → Category picker
7. User sets frequency → Daily/weekly config
8. User sets pledge amount → Dollar slider
9. User invites witness(es) → Contact picker
10. User confirms → Challenge starts
11. User sees dashboard → First check-in prompt

**Happy Path Duration:** [[PLACEHOLDER: e.g., "3-5 minutes"]]

**Drop-off Risks:**
- Step 6: Overwhelmed by options
- Step 8: Hesitation about money commitment
- Step 9: No contacts to invite

```mermaid
flowchart TD
    A[Download App] --> B[Welcome Screen]
    B --> C[Get Started]
    C --> D[Account Creation]
    D --> E[Profile Setup]
    E --> F[Challenge Intro]
    F --> G[Create Challenge]
    G --> H[Select Habit]
    H --> I[Set Frequency]
    I --> J[Set Pledge]
    J --> K[Invite Witnesses]
    K --> L[Confirm & Start]
    L --> M[Dashboard]
```

---

### Flow 2: Join Challenge via Invite

**Goal:** Invited user joins an existing challenge from a friend's invitation.

**Flow Spec (Plain Text):**
1. User receives invite link → SMS/email/DM
2. User taps link → Deep link to app/store
3. (If new) User completes quick signup → Minimal friction
4. User sees challenge preview → Details + friend who invited
5. User reviews terms → Pledge amount, duration, rules
6. User taps "Join Challenge" → Confirmation
7. User sees shared dashboard → Both participants visible

**Drop-off Risks:**
- Step 2: App not installed, store redirect friction
- Step 5: Pledge amount surprise

```mermaid
flowchart TD
    A[Receive Invite] --> B[Tap Link]
    B --> C{App Installed?}
    C -->|No| D[App Store]
    D --> E[Download & Open]
    C -->|Yes| F[Open App]
    E --> G[Quick Signup]
    F --> G
    G --> H[Challenge Preview]
    H --> I[Review Terms]
    I --> J[Join Challenge]
    J --> K[Shared Dashboard]
```

---

### Flow 3: Daily Check-in with Proof

**Goal:** User completes daily check-in by submitting proof of habit completion.

**Flow Spec (Plain Text):**
1. User receives reminder → Push notification
2. User opens app → Dashboard or notification deep link
3. User sees check-in prompt → Today's challenge card
4. User taps "Check In" → Proof submission screen
5. User captures/uploads proof → Camera or gallery
6. User adds optional note → Text input
7. User submits → Confirmation animation
8. User sees updated status → Progress indicator
9. Witnesses are notified → Push to review

**Timing Window:** [[PLACEHOLDER: e.g., "6am-10pm local time"]]

```mermaid
flowchart TD
    A[Push Reminder] --> B[Open App]
    B --> C[Dashboard]
    C --> D[Check-in Prompt]
    D --> E[Tap Check In]
    E --> F[Capture Proof]
    F --> G[Add Note]
    G --> H[Submit]
    H --> I[Confirmation]
    I --> J[Notify Witnesses]
```

---

### Flow 4: Viewing Feed and Reacting

**Goal:** User engages with social feed, sees friends' progress, reacts supportively.

**Flow Spec (Plain Text):**
1. User opens app → Landing on feed tab
2. User scrolls feed → Chronological/algorithmic
3. User sees friend's check-in → Proof + context
4. User taps reaction → Emoji or encouragement
5. User optionally comments → Text input
6. Friend receives notification → Social feedback

```mermaid
flowchart TD
    A[Open App] --> B[Feed Tab]
    B --> C[Scroll Feed]
    C --> D[See Friend's Check-in]
    D --> E[Tap Reaction]
    E --> F[Optional Comment]
    F --> G[Friend Notified]
```

---

### Flow 5: Dispute Flow

**Goal:** Handle cases where proof validity is questioned fairly and transparently.

**Flow Spec (Plain Text):**
1. Witness reviews proof → Proof detail view
2. Witness finds issue → Unclear/invalid proof
3. Witness taps "Flag" → Dispute initiation
4. System prompts reason → Dropdown + optional note
5. User is notified → Dispute notification
6. User responds → Provide additional context/proof
7. Resolution occurs → Witnesses vote or moderator decides
8. Outcome communicated → Both parties notified
9. Appeal option (if applicable) → Time-limited

**Sensitive Moments:**
- Step 5: User may feel attacked
- Step 8: Loser may feel unfairly treated

```mermaid
flowchart TD
    A[Witness Reviews Proof] --> B{Proof Valid?}
    B -->|Yes| C[Approve]
    B -->|No| D[Flag Dispute]
    D --> E[Select Reason]
    E --> F[User Notified]
    F --> G[User Responds]
    G --> H[Resolution]
    H --> I{Outcome}
    I -->|Upheld| J[Pledge Affected]
    I -->|Overturned| K[No Penalty]
    J --> L[Appeal Option]
    K --> L
```

---

## Emotion Curve

```
Excitement  ████████░░░░░░░░░  Onboarding
Anxiety     ░░████████░░░░░░░  First Pledge
Confidence  ░░░░░░████████░░░  Week 1 Wins
Pride       ░░░░░░░░░░████████  Challenge Complete
```

---

## Key Metrics by Stage

| Stage | Primary Metric | Target |
|-------|----------------|--------|
| Onboarding | Completion rate | [[PLACEHOLDER: e.g., >70%]] |
| First Challenge | Challenge creation rate | [[PLACEHOLDER]] |
| Daily Check-in | Check-in completion rate | [[PLACEHOLDER]] |
| Social | Reactions per check-in | [[PLACEHOLDER]] |
| Retention | 7-day retention | [[PLACEHOLDER]] |

---

## Agent Instructions

When updating journey maps:
- Add new flows at end of Key Flows section
- Update metrics targets based on new data
- Preserve Mermaid diagrams even if not rendered
- Flag flows that reference deprecated features

---

## Review Checklist
- [ ] All journey stages have defined emotions
- [ ] Pain points are specific and actionable
- [ ] Opportunities link to potential features
- [ ] Key flows cover core use cases
- [ ] Drop-off risks identified per flow
- [ ] Mermaid diagrams match flow specs
- [ ] Metrics have measurable targets

---

## Change Log
| Date | Author | Summary |
|------|--------|---------|
| [[PLACEHOLDER: YYYY-MM-DD]] | [[PLACEHOLDER: Author]] | Initial creation |
