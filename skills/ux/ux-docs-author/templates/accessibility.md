# Accessibility Guidelines

## Purpose
Ensure PledgeUp is usable by everyone, including users with disabilities. Define standards for mobile accessibility across iOS and Android.

## Audience
- Product designers
- Engineers
- QA testers
- AI agents performing accessibility audits

## Inputs Required
- WCAG 2.1 AA target confirmation
- Platform-specific guidelines (iOS HIG, Material Design)
- Current accessibility audit results
- User feedback from assistive technology users

---

# PledgeUp Accessibility Guidelines

**WCAG Target:** 2.1 Level AA  
**Last Updated:** [[PLACEHOLDER: YYYY-MM-DD]]  
**A11y Lead:** [[PLACEHOLDER: Name]]

---

## 1. Core Principles

### 1.1 Perceivable
Information must be presentable in ways all users can perceive.

### 1.2 Operable
Interface must be operable via multiple input methods.

### 1.3 Understandable
Information and UI operation must be understandable.

### 1.4 Robust
Content must work with current and future assistive technologies.

---

## 2. Visual Accessibility

### 2.1 Color Contrast

| Element | Minimum Ratio | Target |
|---------|---------------|--------|
| Body text (16px+) | 4.5:1 | 7:1 preferred |
| Large text (18px+ or 14px bold) | 3:1 | 4.5:1 preferred |
| UI components & graphics | 3:1 | 4.5:1 preferred |
| Focus indicators | 3:1 | Required |

**Testing Tools:**
- iOS: Accessibility Inspector
- Android: Accessibility Scanner
- Design: Figma contrast plugins, WebAIM Contrast Checker

### 2.2 Color Independence

- Never use color alone to convey information
- Add icons, text labels, or patterns alongside color
- Error states: red + icon + text explanation
- Success states: green + checkmark + text confirmation

### 2.3 Dynamic Type Support

| Text Role | Min Size | Max Size | Scaling |
|-----------|----------|----------|---------|
| Body | 16px | 32px | Linear |
| Caption | 12px | 24px | Linear |
| Headlines | 24px | 48px | Linear |
| Buttons | 16px | 28px | Constrained |

**Implementation:**
- iOS: Use Dynamic Type with `UIFontMetrics`
- React Native: Use `PixelRatio.getFontScale()` or `react-native-size-matters`

### 2.4 Layout Adaptation

- Support 200% text scaling without horizontal scrolling
- Allow content reflow for larger text
- Test at max accessibility sizes

---

## 3. Touch & Interaction

### 3.1 Touch Target Sizing

| Platform | Minimum Size | Recommended |
|----------|--------------|-------------|
| iOS | 44x44 pt | 48x48 pt |
| Android | 48x48 dp | 56x56 dp |

**Rules:**
- Interactive elements must meet minimum size
- Spacing between targets: minimum 8px
- Small visual elements can have larger tap areas

### 3.2 Gesture Alternatives

| Gesture | Alternative Required |
|---------|---------------------|
| Swipe to delete | Delete button or long-press menu |
| Pull to refresh | Refresh button |
| Pinch to zoom | Zoom buttons |
| Double-tap | Single tap option |
| Long press | Visible menu trigger |

### 3.3 Timing & Motion

- No time limits on form completion
- Extend or disable session timeouts when possible
- Check-in windows should accommodate all users
- Avoid auto-advancing carousels

---

## 4. Screen Reader Support

### 4.1 Semantic Structure

| Element | Accessibility Role | Label Pattern |
|---------|-------------------|---------------|
| Buttons | `button` | Action verb: "Submit proof" |
| Links | `link` | Destination: "View challenge details" |
| Images | `image` | Descriptive: "Photo proof of morning run" |
| Headings | `heading` | Level 1-6 hierarchy |
| Lists | `list` | Announce count |
| Forms | `form` | Label association |

### 4.2 Labeling Requirements

**Buttons:**
- Accessible label describes action
- Avoid "Click here" or icon-only without label
- Include state: "Submit proof, button, disabled"

**Images:**
- Decorative: `accessibilityElementsHidden={true}`
- Informative: Descriptive `accessibilityLabel`
- Complex: Extended description via hint

**Forms:**
- Every input has associated label
- Error messages linked to field
- Required fields indicated

### 4.3 Focus Order

1. Follow visual reading order (left-to-right, top-to-bottom)
2. Modal focus traps within modal
3. Return focus after modal dismissal
4. Skip repetitive navigation with skip links

### 4.4 Announcements

| Event | Announcement Type | Example |
|-------|-------------------|---------|
| Screen load | Title announcement | "Dashboard, heading" |
| Form error | Alert | "Error: Photo required" |
| Success | Status | "Proof submitted successfully" |
| Loading | Polite | "Loading challenge details" |
| Network error | Assertive | "Connection lost. Tap to retry." |

---

## 5. Motion & Animation

### 5.1 Reduced Motion

Respect `prefers-reduced-motion` / iOS "Reduce Motion" setting:

| Animation Type | Default | Reduced Motion |
|----------------|---------|----------------|
| Screen transitions | Slide/fade | Instant cut |
| Success animations | Confetti/checkmark | Static icon |
| Loading spinners | Rotation | Pulsing opacity |
| Parallax effects | Enabled | Disabled |

### 5.2 Animation Guidelines

- Duration: 150-300ms for micro-interactions
- Avoid flashing content (>3 flashes/second triggers seizures)
- Provide pause/stop for auto-playing media
- No infinite loops without user control

---

## 6. Screen-Specific Checklists

### 6.1 Onboarding Screens
- [ ] Progress indicator announces current step
- [ ] Skip option available and accessible
- [ ] Form fields have labels and error states
- [ ] Next/Continue buttons meet touch targets

### 6.2 Dashboard
- [ ] Challenge cards have meaningful labels
- [ ] Progress indicators convey value to screen readers
- [ ] Pull-to-refresh has button alternative
- [ ] Empty states are announced

### 6.3 Check-in Flow
- [ ] Camera access explained before prompt
- [ ] Photo preview has description
- [ ] Timer (if any) is non-blocking
- [ ] Submission feedback announced

### 6.4 Social Feed
- [ ] Feed items have meaningful labels
- [ ] Infinite scroll has "Load more" alternative
- [ ] Reactions accessible via tap (not long-press only)
- [ ] User avatars have alt text

### 6.5 Settings
- [ ] Toggle states announced
- [ ] Destructive actions have confirmation
- [ ] Navigation hierarchy is clear
- [ ] Links indicate external destinations

---

## 7. Testing Protocol

### 7.1 Automated Testing
- Run Accessibility Scanner (Android) on every build
- Use `jest-axe` or similar for component tests
- CI integration for automated checks

### 7.2 Manual Testing

| Test | iOS | Android |
|------|-----|---------|
| VoiceOver | Required | — |
| TalkBack | — | Required |
| Switch Control | Recommended | Recommended |
| Keyboard (external) | Recommended | Recommended |
| Magnification | Recommended | Recommended |
| Inverted colors | Required | Required |
| Dynamic type max | Required | Required |

### 7.3 Testing Frequency
- New features: Before merge
- Releases: Full audit before each release
- Quarterly: Comprehensive third-party audit

---

## Agent Instructions

When auditing accessibility:
- Check contrast ratios for all color combinations
- Verify touch targets meet minimums
- Test screen reader labels for clarity
- Flag missing alt text on images
- Propose fixes with severity (Critical/Major/Minor)

---

## Review Checklist
- [ ] Contrast ratios documented and compliant
- [ ] Touch targets meet platform minimums
- [ ] Screen reader labels are descriptive
- [ ] Motion respects reduced motion preference
- [ ] Forms have proper label associations
- [ ] Focus order is logical
- [ ] Screen-specific checklists are complete
- [ ] Testing protocol is defined

---

## Change Log
| Date | Author | Summary |
|------|--------|---------|
| [[PLACEHOLDER: YYYY-MM-DD]] | [[PLACEHOLDER: Author]] | Initial creation |
