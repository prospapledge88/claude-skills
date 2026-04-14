# Design System Documentation

## Purpose
Single source of truth for PledgeUp's visual language, components, and interaction patterns. Powers consistent UI implementation across iOS and Android.

## Audience
- Product designers
- Engineers (React Native/Expo)
- QA testers
- AI agents performing UX audits

## Inputs Required
- Figma library link (if available)
- Current component inventory from codebase
- Brand color specifications
- Typography scale decisions
- Spacing/sizing conventions

---

# [[PLACEHOLDER: Product Name]] Design System

**Version:** [[PLACEHOLDER: e.g., 1.0.0]]  
**Last Updated:** [[PLACEHOLDER: YYYY-MM-DD]]  
**Owner:** [[PLACEHOLDER: Design lead name]]

## 1. Design Tokens

### 1.1 Colors

#### Primary Palette
| Token | Hex | Usage |
|-------|-----|-------|
| `color-primary` | [[PLACEHOLDER: #hex]] | Primary actions, key UI elements |
| `color-primary-light` | [[PLACEHOLDER: #hex]] | Hover states, backgrounds |
| `color-primary-dark` | [[PLACEHOLDER: #hex]] | Pressed states |

#### Semantic Colors
| Token | Hex | Usage |
|-------|-----|-------|
| `color-success` | [[PLACEHOLDER: #hex]] | Positive outcomes, completions |
| `color-warning` | [[PLACEHOLDER: #hex]] | Caution states, pending |
| `color-error` | [[PLACEHOLDER: #hex]] | Errors, failures, disputes |
| `color-info` | [[PLACEHOLDER: #hex]] | Informational, neutral alerts |

#### Neutral Palette
| Token | Hex | Usage |
|-------|-----|-------|
| `color-background` | [[PLACEHOLDER: #hex]] | App background |
| `color-surface` | [[PLACEHOLDER: #hex]] | Cards, modals |
| `color-text-primary` | [[PLACEHOLDER: #hex]] | Body text |
| `color-text-secondary` | [[PLACEHOLDER: #hex]] | Secondary text, captions |
| `color-border` | [[PLACEHOLDER: #hex]] | Dividers, outlines |

### 1.2 Typography

| Token | Font | Size | Weight | Line Height | Usage |
|-------|------|------|--------|-------------|-------|
| `type-display` | [[PLACEHOLDER]] | 32px | Bold | 1.2 | Hero headlines |
| `type-h1` | [[PLACEHOLDER]] | 24px | Semibold | 1.3 | Page titles |
| `type-h2` | [[PLACEHOLDER]] | 20px | Semibold | 1.3 | Section headers |
| `type-h3` | [[PLACEHOLDER]] | 18px | Medium | 1.4 | Subsection headers |
| `type-body` | [[PLACEHOLDER]] | 16px | Regular | 1.5 | Body copy |
| `type-body-small` | [[PLACEHOLDER]] | 14px | Regular | 1.5 | Secondary text |
| `type-caption` | [[PLACEHOLDER]] | 12px | Regular | 1.4 | Labels, timestamps |
| `type-button` | [[PLACEHOLDER]] | 16px | Semibold | 1.0 | Button labels |

### 1.3 Spacing

| Token | Value | Usage |
|-------|-------|-------|
| `space-xs` | 4px | Tight padding, icon gaps |
| `space-sm` | 8px | Inline element spacing |
| `space-md` | 16px | Standard padding |
| `space-lg` | 24px | Section spacing |
| `space-xl` | 32px | Major section breaks |
| `space-xxl` | 48px | Page-level margins |

### 1.4 Border Radius

| Token | Value | Usage |
|-------|-------|-------|
| `radius-sm` | 4px | Small chips, tags |
| `radius-md` | 8px | Buttons, inputs |
| `radius-lg` | 16px | Cards, modals |
| `radius-full` | 9999px | Avatars, pills |

### 1.5 Elevation / Shadows

| Token | Value | Usage |
|-------|-------|-------|
| `shadow-sm` | `0 1px 2px rgba(0,0,0,0.05)` | Subtle lift |
| `shadow-md` | `0 4px 6px rgba(0,0,0,0.1)` | Cards |
| `shadow-lg` | `0 10px 15px rgba(0,0,0,0.15)` | Modals, dropdowns |

---

## 2. Component Inventory

| Name | Purpose | Variants | Props | States | A11y Notes | Figma | Code |
|------|---------|----------|-------|--------|------------|-------|------|
| Button | Primary actions | `primary`, `secondary`, `ghost`, `destructive` | `label`, `icon?`, `disabled?`, `loading?` | default, hover, pressed, disabled, loading | Min 44px touch target | [[PLACEHOLDER: link]] | [[PLACEHOLDER: path]] |
| Input | Text entry | `text`, `password`, `email`, `number` | `label`, `placeholder`, `error?`, `helper?` | default, focus, error, disabled | Label association required | [[PLACEHOLDER: link]] | [[PLACEHOLDER: path]] |
| Card | Content container | `default`, `elevated`, `outlined` | `children`, `onPress?` | default, pressed | Role="button" if interactive | [[PLACEHOLDER: link]] | [[PLACEHOLDER: path]] |
| Avatar | User representation | `sm`, `md`, `lg` | `uri`, `fallback`, `badge?` | loaded, loading, error | Alt text required | [[PLACEHOLDER: link]] | [[PLACEHOLDER: path]] |
| Badge | Status indicator | `success`, `warning`, `error`, `info` | `label`, `icon?` | static | Announce with status | [[PLACEHOLDER: link]] | [[PLACEHOLDER: path]] |
| Toast | Feedback messages | `success`, `error`, `info` | `message`, `action?`, `duration` | entering, visible, exiting | Live region | [[PLACEHOLDER: link]] | [[PLACEHOLDER: path]] |
| BottomSheet | Contextual actions | `default`, `scrollable` | `children`, `snapPoints` | closed, partial, full | Focus trap | [[PLACEHOLDER: link]] | [[PLACEHOLDER: path]] |
| [[PLACEHOLDER: Additional components...]] | | | | | | | |

---

## 3. Interaction Patterns

### 3.1 Navigation
- **Tab Bar**: Bottom navigation with 3-5 primary destinations
- **Stack Navigation**: Push/pop for drill-down flows
- **Modal Navigation**: Full-screen modals for focused tasks

### 3.2 Dialogs & Confirmations
| Type | Use Case | Actions |
|------|----------|---------|
| Alert | Destructive confirmations | Cancel + Confirm |
| Info Modal | Educational content | Dismiss |
| Action Sheet | Multiple options | List of actions + Cancel |
| Bottom Sheet | Contextual actions | Drag to dismiss or explicit close |

### 3.3 Empty States
Structure: Illustration + Headline + Body + CTA
- **No data**: Explain why empty, guide to action
- **Error state**: Explain what went wrong, offer retry
- **Search no results**: Suggest alternatives

### 3.4 Loading States
| Context | Pattern |
|---------|---------|
| Initial load | Skeleton screens |
| Action pending | Button spinner + disabled |
| Background sync | Subtle indicator (don't block) |
| Pull to refresh | Native refresh control |

### 3.5 Toasts & Feedback
- Success: Green, auto-dismiss 3s
- Error: Red, persist until dismissed, include retry if applicable
- Info: Neutral, auto-dismiss 4s

---

## 4. Content Rules & Microcopy

### 4.1 Voice Principles
- Matter-of-fact, not shame
- Encouraging, not condescending
- Clear, not clever

### 4.2 Microcopy Conventions

| Element | Pattern | Example |
|---------|---------|---------|
| Button labels | Verb + Object | "Start Challenge", "Submit Proof" |
| Error messages | What happened + What to do | "Photo upload failed. Tap to retry." |
| Empty states | Explain + Encourage | "No check-ins yet. Start your first challenge!" |
| Success messages | Acknowledge + Next step | "Proof submitted! Your witnesses will review." |

### 4.3 Terminology
| Term | Definition | Usage |
|------|------------|-------|
| Challenge | A habit commitment with stakes | "Create a Challenge" |
| Pledge | The financial stake | "Your $20 pledge" |
| Witness | Friend who verifies check-ins | "Invite a Witness" |
| Check-in | Daily proof submission | "Daily Check-in" |
| Proof | Evidence of habit completion | "Submit Proof" |

---

## 5. Governance

### Adding a New Component
1. Design in Figma with all variants/states
2. Document in this inventory table
3. Implement with accessibility notes
4. Add Storybook/testing coverage
5. Update Change Log

### Modifying Existing Components
1. Propose change with rationale
2. Audit usage across app
3. Update Figma + Code + Docs simultaneously
4. Deprecate old variant if breaking

---

## Agent Instructions

When updating this document:
- Preserve all existing component entries
- Add new tokens/components at end of respective tables
- Never remove entries without explicit instruction
- Flag inconsistencies between Figma links and code paths
- Validate color contrast ratios when adding colors

---

## Review Checklist
- [ ] All color tokens include hex values
- [ ] Typography scale covers all UI text needs
- [ ] Component inventory has Figma + Code links
- [ ] Accessibility notes present for interactive components
- [ ] Microcopy examples align with brand voice
- [ ] Governance process is clear

---

## Change Log
| Date | Author | Summary |
|------|--------|---------|
| [[PLACEHOLDER: YYYY-MM-DD]] | [[PLACEHOLDER: Author]] | Initial creation |
