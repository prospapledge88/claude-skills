# UX Docs Author Skill

A Claude Code Agent Skill for generating and maintaining PledgeUp's UX & Design Knowledge Base documentation.

## Overview

This skill helps you create, update, and audit a comprehensive set of UX documentation for the PledgeUp mobile app. All outputs are optimized for agent-ingestibility—structured, consistent, and actionable.

## Document Types

### Essential UX & Design (A)
1. **Design System Documentation** - Tokens, components, patterns
2. **User Persona Profiles** - User archetypes and behaviors
3. **Journey Maps and User Flows** - End-to-end experiences
4. **Accessibility Guidelines** - Mobile a11y standards
5. **Usability Testing Playbook** - Research methodology

### Philosophy (B)
6. **Design Principles** - Core decision-making values
7. **Brand & Tone of Voice** - Language and communication
8. **Ethical Design Guidelines** - Responsible design guardrails
9. **UX Manifesto** - Vision and strategic direction

## Target Folder Structure

Documents are saved to `pledgeup-ux-kb/`:

```
pledgeup-ux-kb/
├── INDEX.md              # Links to all docs
├── design-system/        # Design tokens & components
├── personas/             # User personas
├── journeys/             # Journey maps & flows
├── accessibility/        # A11y guidelines
├── research-playbook/    # Usability testing docs
└── philosophy/           # Principles, tone, ethics, vision
```

## Example Commands

### 1. Create a New Persona

```
Create a new persona for PledgeUp. Target user: busy professional parents 
who want to model healthy habits for their kids. Age 35-45.
```

### 2. Update the Design System

```
Update the design system documentation with our new color tokens:
- Primary: #6366F1 (Indigo)
- Success: #10B981 (Emerald) 
- Warning: #F59E0B (Amber)
- Error: #EF4444 (Red)
```

### 3. Generate Journey Map

```
Create a journey map for the "dispute resolution" flow. A witness flags 
unclear proof, the challenger responds, and witnesses vote on the outcome.
```

### 4. Audit Accessibility Guidelines

```
Audit our accessibility guidelines against the current app. Flag any gaps 
and propose issues for our backlog.
```

### 5. Write Brand & Tone Guidelines

```
Write the brand and tone of voice guidelines for PledgeUp. Our voice 
should be: encouraging, honest, warm, clear, and respectful. Include 
specific microcopy examples for check-in reminders and error messages.
```

### 6. Draft UX Manifesto

```
Draft a UX manifesto for PledgeUp. Our north star is creating the most 
supportive habit-building experience. Include 5 experience pillars and 
non-goals around shame-based mechanics and engagement hacking.
```

### 7. Create Design Principles

```
Create design principles for PledgeUp based on our anti-shame philosophy. 
Include principles for: trust, fairness, progress over perfection, and 
motivation over manipulation.
```

### 8. Generate Usability Test Plan

```
Generate a usability test plan for testing the new onboarding flow. We 
want to test with 6 participants, moderated remote sessions, focusing on 
time-to-first-challenge completion.
```

### 9. Update Existing Document

```
Update the Design Principles document. Add a new principle about 
"Accessible to All" - making sure every user regardless of ability has 
a full experience.
```

### 10. Batch Create All Docs

```
Initialize the complete UX knowledge base. Create all 9 documents using 
templates with appropriate placeholders for sections we don't have data for yet.
```

## Output Features

All generated documents include:

- **Structured sections** with consistent headings
- **Review Checklist** for quality gates
- **Change Log** for version tracking
- **Agent Instructions** for safe automated updates
- **Placeholders** in format: `[[PLACEHOLDER: description]]`

## Workflows

### Create
1. Reference appropriate template
2. Ask for inputs only when needed
3. Generate complete document
4. Save to target location

### Update
1. Read existing document
2. Preserve Change Log history
3. Add new Change Log entry
4. Update specified sections

### Audit
1. Compare document against template structure
2. Flag gaps and inconsistencies
3. Propose actionable TODOs (Linear/Jira-ready)

## Templates Location

All templates are in `templates/`:
- `design-system.md`
- `persona.md`
- `journey-map.md`
- `accessibility.md`
- `usability-playbook.md`
- `design-principles.md`
- `brand-tone.md`
- `ethical-design.md`
- `ux-manifesto.md`

## Examples Location

Filled examples are in `examples/`:
- `design-principles.example.md` - Complete design principles
- `persona.example.md` - Sample persona (Maya Chen)

## Tips

1. **Start with philosophy docs** - They inform all other documents
2. **Use examples as reference** - See how placeholders get filled
3. **Audit regularly** - Run audits after major feature changes
4. **Keep Change Logs updated** - Future you will thank present you
