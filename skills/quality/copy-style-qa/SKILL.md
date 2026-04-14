---
name: copy-style-qa
description: >-
  Audit PledgeUP UI copy against the house writing style guide. Accepts
  copy strings with element type and surface context, flags violations
  by severity (Block/Flag), and suggests compliant rewrites.
  Use when reviewing copy decks, screen designs, or UI strings for style
  consistency. Triggers include: "review this copy", "check these strings",
  "audit this screen", "QA this copy", "flag style issues", "is this copy
  consistent", "copy review", "microcopy check", "style audit".
  Do NOT use for: writing new copy from scratch (use content-research-writer),
  evaluating document quality (use self-evaluation-rubric), PledgeUP UX
  documentation (use ux-docs-author), general grammar/proofreading, or
  writing new conversion copy from scratch (use conversion-copy-writer).
---

# Copy Style QA

Audit PledgeUP UI copy against the house writing style guide.

## How It Works

1. Read `docs/pledgeup-writing-style-guide.md` — this is the only reference file
2. Accept copy strings in any format (table, JSON, plain text)
3. Classify each string by element type and surface (confirm with user if uncertain)
4. Audit each string against applicable rules from the style guide
5. Report violations in a structured table with rule IDs and severity
6. Suggest compliant rewrites for each violation

## Input

Accept copy input in any format. If providing structured input, use element type + surface + text.

**Template variables:** If strings contain interpolation tokens (`{{variable}}`, `{variable}`, `%s`), treat each token as a placeholder noun or number. Do not flag casing or punctuation on the token itself. Count each token as one word for CTA rules. When sentence completeness is relevant (PUNCT-01), treat name-type tokens as subjects.

## Classification Confirmation

**When the user provides plain text without element types or surfaces, you MUST present your classification and get confirmation before auditing.**

Present a classification table:
```
| # | Text | Classified As | Surface | Confidence |
```

Wait for the user to confirm or correct before proceeding. This prevents misclassification from silently corrupting the audit — especially for TONE-01 vs TONE-02 conflicts where getting the surface wrong produces the *opposite* of the correct recommendation.

**Default to the more restrictive classification when uncertain:**
- Could be toast or body → default to body (more rules apply)
- Could be destructive or generic → default to destructive (prevents harmful tone advice)
- Single-word string with no context → ask the user rather than guessing

## TONE-01 / TONE-02 Conflict Resolution

TONE-01 (use contractions) and TONE-02 (keep formal) conflict when surface tagging is incomplete. **Before applying TONE rules, check the string's content:**

If the string contains language about **data loss, account deletion, payment, charges, billing, legal terms, or irreversible actions**, apply TONE-02 regardless of the tagged surface.

Example: `"You will not be charged until the trial ends."` tagged as `surface=settings` → TONE-02 applies because of billing content. Do NOT flag as a TONE-01 violation.

## Audit Output

**Report table:**
```
| # | Element | Surface | Original | Issue | Severity | Rule | Suggested Fix |
```

**Severity:**
- **Block:** Meaning ambiguity, safety/compliance risk, wrong brand name, mixed locale
- **Flag:** Consistency, polish, or preference issue

**Verdict:** PASS (no Block issues) or FAIL (any Block issue present)

**Riskiest patterns:** Note any systemic issues (e.g., "mixed casing across 3 buttons").

## Rewrite Protocol

For each violation:
1. Preserve meaning and required legal/product terminology
2. Fix mechanical violations (casing, punctuation, numbers/units, locale)
3. Fix clarity (add "what happened / what to do" for errors)
4. Fix tone (only after mechanics and clarity are stable)
5. Check against glossary (brand terms, compound terms)

Output: Before → After, rules triggered, severity, confidence (High if mechanical, Medium if meaning/tone adjusted).

## Escalation

**Flag for human review — do not auto-fix — when:**
- Meaning changes could affect motivation, mental health tone, or emotional safety
- String involves billing, identity, health data, or account security
- Conflicts between house style and iOS platform conventions
- String is in a legal or regulatory context

Mark in the audit table as: `⚠ ESCALATE — [reason]`

## Invariants

1. **Never rewrite branded terms** (PledgeUP, Challenge Room) — only flag if misspelt
2. **Never add punctuation to buttons** — only flag and remove
3. **Always reference rule IDs** in audit output — no unexplained flags
4. **Always state the pass/fail verdict** at the end of every audit

## Quick Reference

| Situation | Action |
|-----------|--------|
| User provides structured copy strings | Audit directly (steps 4-6) |
| User provides plain text without metadata | Classify, present table, confirm with user, then audit |
| User provides a screenshot | Ask for strings in text format (v2 not yet supported) |
| User asks "is this copy OK?" | Run audit, give pass/fail verdict |
| User asks for a rewrite only | Skip audit table, go straight to rewrites |
| String is in a legal context | Flag for escalation, do not auto-fix |
| User disputes a finding | Reassess the string against the cited rule, update finding and verdict, explain reasoning |
| User wants to re-audit after fixes | Accept updated strings, confirm fixes resolve cited violations |
| User wants to waive a Flag issue | Record the waiver with rationale, note in the summary |
