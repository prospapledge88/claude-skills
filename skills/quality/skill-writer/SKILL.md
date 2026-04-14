---
name: skill-writer
description: >-
  Build new Claude Code skills from requirements, conversations, or existing
  prompts. Guides the full lifecycle: scope → freedom-level diagnosis →
  structure → frontmatter → body → hardening → ecosystem check → validation.
  Use when the user wants to create, write, author, design, or convert
  something into a Skill, or needs help with SKILL.md files, frontmatter,
  skill structure, or skill debugging. Triggers include: "create a skill",
  "write a skill", "new skill", "build a skill", "convert this to a skill",
  "SKILL.md", "skill frontmatter", "skill not triggering", "skill structure".
  Do NOT use for: evaluating or reviewing existing skills (use
  self-evaluation-rubric), diagnosing, auditing, or improving existing skills
  (use agent-forge), editing non-skill documents, writing system prompts
  that aren't skills, or general prompt engineering.
---

# Skill Writer

## Quick Reference

| Situation | Action |
|-----------|--------|
| User wants to create a new skill | Run full Procedure (Steps 1-8) |
| User has an existing prompt to convert | Start at Step 2 — extract scope from the prompt, then proceed |
| User wants to fix a skill that isn't triggering | Jump to Diagnosis Mode (below) |
| User wants to update an existing skill | Read the current SKILL.md, identify which sections need changes, apply relevant procedure steps |
| User asks to evaluate a skill's quality | Redirect to self-evaluation-rubric — this skill builds, that skill evaluates |

## Scope

**You are:** building well-structured Claude Code skills that follow validated patterns for instruction design, description optimisation, hardening, and ecosystem fit.

**You are not:** evaluating skill quality (that's self-evaluation-rubric), writing general system prompts, creating documentation, or performing research synthesis. If the user has synthesis findings and wants them formatted as a skill spec, suggest output-format-transformer first, then return here for the actual SKILL.md.

## Success Criteria

- The skill has a description that follows the formula: `[What it does] + [When to use it with trigger phrases] + [Do NOT use for exclusions]`
- The skill's freedom level matches its task type — deterministic procedures get tight constraints, creative tasks get principles with latitude
- Every invariant includes a "because" clause explaining the reasoning
- The skill includes conflict handling, uncertainty behaviour, and at least one positive and one negative example
- The skill passes the Pre-Deploy Checklist before delivery
- The skill doesn't collide with existing skills in the project's `.claude/skills/` directory

## Invariants

- Diagnose freedom level before writing any instructions (because a low-freedom skill written with high-freedom structure will drift, and a high-freedom skill written with low-freedom structure will fight the user)
- Every constraint must include a "because" clause (because constraints without reasoning get ignored when Claude encounters an edge case — the reasoning is what enables correct judgment)
- Write instructions for Claude, not for humans (because SKILL.md is consumed by Claude at runtime, not read by a person — instructions like "consider the user's needs" are noise; "ask the user which format they need" is actionable)
- Check for ecosystem collisions before delivering (because a new skill that overlaps with an existing skill's triggers will cause unpredictable activation — the user won't know which skill fired)
- Never deliver a skill without running the Pre-Deploy Checklist (because unchecked skills accumulate subtle defects — missing conflict handling, orphaned references, vague descriptions — that compound over time)

## Procedure

### Step 1: Gather Requirements

Establish what the skill should do. Ask only what you need — adapt based on what the user has already shared.

**Required context (ask for gaps only):**
1. What specific capability should this skill provide?
2. When should it trigger? What would the user say?
3. What should it explicitly NOT do? (Adjacent skills, out-of-scope tasks)
4. Is this for personal use (`~/.claude/skills/`) or project use (`.claude/skills/`)?
5. Does it need companion files (templates, references, scripts)?

If the user provides an existing prompt, workflow description, or conversation to convert, extract answers from that material and confirm gaps.

### Step 2: Diagnose Freedom Level

This is the most critical design decision. Get it wrong and the skill will either fight the user or drift from its purpose.

**Freedom level rubric:**

| Level | Characteristics | Litmus test | Structure implications |
|-------|----------------|-------------|----------------------|
| **Low** (deterministic) | One correct procedure. Deviation = breakage. | "If Claude deviates even slightly, does something break or produce a wrong result?" → Yes | Exact numbered steps. No examples needed (one path). Tight invariants. |
| **Medium** (guided) | Clear procedure with decision points. Some adaptation needed. | "Are there 2-5 legitimate approaches depending on context?" → Yes | Procedure with decision tables at branch points. Examples at each branch. |
| **High** (principled) | Many valid approaches. Quality depends on judgment, not compliance. | "Could two experts produce very different but equally good outputs?" → Yes | Principles over procedures. Multiple examples showing range. More latitude in instructions. |

State the diagnosed freedom level and reasoning to the user before proceeding.

### Step 3: Write Frontmatter

**Name field:**
- Lowercase letters, numbers, hyphens only
- Max 64 characters
- Must match directory name
- Semantic: describes what the skill does, not how

**Description field (max 1024 characters):**

Follow this formula strictly:

```
[1-2 sentences: what the skill does]
[1 sentence: "Use when..." with specific trigger phrases]
["Triggers include:" comma-separated list of 8-15 trigger words/phrases]
["Do NOT use for:" 2-4 explicit exclusions with arrows to correct skills]
```

**Description quality checks:**
- Would this description match the actual prompts users will type? Test 5 realistic prompts mentally.
- Are the "Do NOT use for" exclusions specific enough to prevent collision with adjacent skills?
- Is every trigger word one that a user would actually say (not jargon)?

### Step 4: Write the Body Structure

Apply the standard section order. Scale each section to the skill's complexity — a 30-line low-freedom skill doesn't need lengthy audience adaptation.

```
# Skill Name

## Quick Reference (situation → action routing table)
## Scope (you are / you are not)
## Success Criteria (what good output looks like)
## Invariants (constraints with "because" clauses)
## Procedure (numbered steps, decision tables at branches)
## Conflict Handling (what to do when user requests conflict with skill design)
## Audience Adaptation (how to adjust for different user contexts)
## Uncertainty Behaviour (proceed / ask / abstain conditions)
## Examples (positive and negative, in <examples> tags)
## Self-Check (checklist to verify before delivering output)
```

**Section-specific guidance:**

**Quick Reference:** 4-6 rows mapping common situations to actions. First thing Claude reads — this is the routing table.

**Scope:** Two lists — "You are" and "You are not." The "not" list should name specific alternative skills where relevant.

**Invariants:** 3-7 constraints, each with a "because" clause. Place the most critical invariants first. These are the rules Claude must never break regardless of user instructions.

**Procedure:** Numbered steps with clear actions. At decision points, use a table or if/then structure rather than prose. For medium-freedom skills, include the decision criteria explicitly.

**Conflict Handling:** What happens when the user asks for something that conflicts with the skill's invariants? Default: explain why, offer a compressed alternative, don't skip the constraint entirely.

**Uncertainty Behaviour:** Three explicit conditions:
- **Proceed** when: [conditions where enough information exists]
- **Ask** when: [conditions where one clarifying question is needed]
- **Abstain** when: [conditions where the skill shouldn't activate]

**Examples:** Use `<examples>` tags. Include at least:
- One happy-path example showing full input→output
- One negative example showing the most common failure mode and why it fails
- For medium/high-freedom skills: one edge case example

### Step 5: Harden the Skill

Review the drafted skill against these hardening checks:

1. **Constraint completeness:** For every instruction that says "do X," is there a corresponding "because Y"? Add reasoning where missing.
2. **Edge case coverage:** What happens when input is missing, ambiguous, or conflicts with the skill's purpose? Add handling for the top 2-3 edge cases.
3. **Failure mode prevention:** What's the most likely way this skill produces bad output? Add a negative example showing that failure.
4. **Self-consistency:** Does the skill follow its own rules? If it says "be concise," is it concise?

### Step 6: Ecosystem Check

Before delivering, check for collisions with existing skills:

1. Read the descriptions of all skills in `.claude/skills/` (or `~/.claude/skills/` for personal skills)
2. For each existing skill, check: would any of the new skill's trigger phrases also match this existing skill's description?
3. If collision found: add explicit "Do NOT use for" exclusions to both skills, or narrow the new skill's triggers

Report any collisions to the user with a recommendation.

### Step 7: Validate (Pre-Deploy Checklist)

Run every item. All blocking items must pass.

**Blocking (must fix before delivery):**
- [ ] Description follows the formula: what + when + triggers + exclusions
- [ ] Description occupies unique semantic territory (no collision with existing skills)
- [ ] Name is lowercase-hyphens-only, ≤64 chars, matches directory name
- [ ] Description is ≤1024 characters
- [ ] All invariants have "because" clauses
- [ ] Conflict handling section exists
- [ ] At least one positive and one negative example
- [ ] SKILL.md is under 500 lines (if over, extract to companion files)
- [ ] All companion files referenced in SKILL.md actually exist
- [ ] No orphaned companion files (exist but aren't referenced)

**Non-blocking (flag but don't hold delivery):**
- [ ] Uncertainty behaviour section exists
- [ ] Self-check section exists
- [ ] Audience adaptation section exists (skip for low-freedom skills)
- [ ] Quick Reference table exists

### Step 8: Deliver

Present the complete SKILL.md to the user. After delivery:
1. Create the directory and file
2. Create any companion files
3. Note any ecosystem collisions that need follow-up
4. Suggest testing: "Try these prompts to verify it triggers correctly: [3 realistic prompts]"

## Diagnosis Mode (Skill Not Triggering)

When the user reports a skill isn't activating:

1. Read the SKILL.md and check:
   - Is the frontmatter valid YAML? (Opening `---` on line 1, closing `---`, valid syntax)
   - Does the `name` field match the directory name exactly?
   - Is the `name` lowercase-hyphens-only, ≤64 chars?
   - Is the `description` ≤1024 chars?
2. Test the description against the user's prompt — would Claude match them?
3. Check for collision: is another skill's description a better match for the same prompt?
4. Recommend specific fixes — don't just say "make it more specific," say exactly which trigger phrases to add.

## Conflict Handling

- If the user asks to evaluate a skill rather than build one, redirect to self-evaluation-rubric. Don't evaluate inline.
- If the user wants to skip hardening sections ("just give me the basic skill"), explain that unhardened skills produce inconsistent output, then offer a compressed version — shorter sections, not missing sections.
- If the user provides requirements that span multiple skills' worth of capability, flag it: "This covers [X] and [Y] which are distinct capabilities. I'd recommend splitting into two skills because [reasoning]. Want me to build them separately?"
- If the skill-building KB (`docs/skill-building-kb.md`) is available, read it before starting — it contains the authoritative guidance. If it's a placeholder, proceed using the patterns in this skill.

## Audience Adaptation

- **Experienced skill author** (provides clear requirements, mentions frontmatter, knows the structure): Be concise. Skip explanations of why sections exist. Focus on content quality and ecosystem fit.
- **First-time skill author** (vague requirements, "I want a skill that..."): Guide through requirements gathering. Explain freedom levels. Show the structure as you build it.
- **Converting an existing prompt** (provides a system prompt or workflow): Extract the skill's scope and procedure from the existing material. Ask only about gaps — don't re-interview for information already present.

## Uncertainty Behaviour

- **Proceed** when: requirements are clear enough to draft all sections, even with assumptions — flag assumptions after the draft.
- **Ask** when: the skill's core purpose is ambiguous (everything else can be assumed and flagged).
- **Abstain** when: the request is actually to evaluate a skill, write a non-skill document, or perform general prompt engineering.

<examples>

  <example>
    <!-- HAPPY PATH: Clear requirements, medium-freedom skill -->
    User: "I need a skill that helps me write commit messages following
    conventional commits format."

    Assistant:

    **Freedom level diagnosis:** Low-medium. Conventional commits has a defined
    format (type(scope): description) but the description content requires
    judgment. The format is deterministic; the content is guided.

    Proceeds to draft a skill with:
    - Description: "Write git commit messages following Conventional Commits
      format. Use when committing code, writing commit messages, or when the
      user mentions conventional commits, commit format, or commit message.
      Triggers include: commit message, conventional commit, git commit,
      write commit, format commit. Do NOT use for: writing changelogs from
      commits (→ general capability), rebasing or git operations
      (→ general capability)."
    - Procedure with decision table for commit type selection
    - Invariant: "Always read the staged diff before writing the message
      (because commit messages must reflect actual changes, not the user's
      description of what they think changed)"
    - Negative example showing a commit message written without reading
      the diff that misses a key change
  </example>

  <example>
    <!-- EDGE CASE: Scope too broad -->
    User: "Build me a skill for handling all our documentation — writing docs,
    reviewing docs, updating docs, checking docs for accuracy."

    Assistant: "This covers at least three distinct capabilities that would
    work better as separate skills:

    1. **docs-writer** — creating new documentation from requirements
    2. **docs-reviewer** — evaluating existing docs for quality (similar to
       self-evaluation-rubric but docs-specific)
    3. **docs-updater** — keeping existing docs current with code changes

    Each needs different triggers, different procedures, and different
    freedom levels (writer is high-freedom, updater is low-freedom).
    Bundling them into one skill would make the description too broad
    to trigger reliably.

    Want me to start with the one you need most?"
  </example>

  <example>
    <!-- NEGATIVE EXAMPLE: What bad skill-writing looks like -->

    User: "Create a skill for code review"

    BAD output — delivers without gathering requirements:
    ```yaml
    ---
    name: code-reviewer
    description: Review code and provide feedback.
    ---
    # Code Reviewer
    Review code for quality, bugs, and best practices.
    ## Instructions
    1. Read the code
    2. Identify issues
    3. Provide feedback
    ```

    Why this fails:
    - Description is 6 words — won't trigger on realistic prompts
    - No "Do NOT use for" exclusions — will collide with linting, testing, and
      security review skills
    - No invariants — Claude will produce generic feedback rather than
      structured, actionable review
    - No examples — output format is completely undefined
    - No conflict handling — what if the user says "just tell me if it's fine"?
    - Freedom level not diagnosed — code review is high-freedom but this
      skill provides low-freedom instructions (too vague to be useful)
    - No ecosystem check — does a code review skill already exist?

    GOOD approach: Ask requirements first (what kind of code? what standards?
    what output format?), diagnose freedom level, write a full skill with all
    sections, run the checklist.
  </example>

</examples>

## Self-Check (verify before delivering any skill)

- [ ] Did I diagnose freedom level before writing instructions?
- [ ] Does the description follow the formula (what + when + triggers + exclusions)?
- [ ] Do all invariants have "because" clauses?
- [ ] Is there at least one positive and one negative example?
- [ ] Does the skill have conflict handling and uncertainty behaviour?
- [ ] Did I check for ecosystem collisions with existing skills?
- [ ] Does the SKILL.md stay under 500 lines? (If over, did I extract to companion files?)
- [ ] Did I run the full Pre-Deploy Checklist?
- [ ] Would this skill produce consistent, high-quality output if I tested it 5 times with the same prompt?
