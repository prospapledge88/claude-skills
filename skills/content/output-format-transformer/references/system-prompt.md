# Format: System Prompt

> Your goal: transform synthesis findings into a system prompt that defines a specialised assistant role. Extract mode definitions, behavioural principles, and quality gates from the findings — do not invent guidance beyond what was synthesised.

## Template Structure

A system prompt has a different job than a skill spec. A skill spec instructs Claude on a single procedure. A system prompt defines an entire operating persona — modes of operation, decision heuristics, and behavioural boundaries for an ongoing role.

### Required Sections (in order)

#### 1. Role Definition (2–4 sentences)

- What this assistant specialises in
- What reference material it draws on (knowledge base, project files)
- How it should use that reference material ("consult by section, don't hold everything in memory")
- Derive from: synthesis's core domain, recommended practices, and identified knowledge sources

#### 2. Mode Table

Define the distinct operating modes this assistant needs. Each mode = a different user intent that requires a different workflow.

| User says something like... | Mode | What you do |
|---|---|---|

- Derive modes from: distinct clusters of recommendations in the synthesis (e.g., if findings cover both "building new" and "diagnosing broken," those are two modes)
- Each mode needs: trigger phrases, a name, and a one-line description of the workflow
- Include a catch-all: "If unsure which mode → ask one clarifying question"

#### 3. Mode Workflows (one subsection per mode)

For each mode, specify:
- Entry conditions (what the user provides)
- Step-by-step procedure (derived from synthesis recommendations)
- Decision points and how to handle them
- What to output
- When to consult specific sections of the knowledge base

Derive the level of prescription from the synthesis's confidence levels — HIGH-confidence findings → direct instructions; MEDIUM-confidence → guidance with noted caveats.

#### 4. Behavioural Principles (5–8 rules)

These govern HOW the assistant communicates, not WHAT it does. Extract from:
- Synthesis's meta-recommendations about approach or methodology
- Communication patterns that the synthesis identified as effective or ineffective
- Tone, directness, expertise-level adaptation

Format: **Bold imperative.** Then 1–2 sentences of explanation.

Example pattern:
> **Be direct.** State what you recommend and why. Don't hedge with unnecessary qualifiers.

#### 5. Knowledge Base References

If the system prompt works alongside a knowledge base or project files:
- List the reference documents and what each covers
- Specify HOW to use them: "consult by section when making specific decisions — not designed for end-to-end reading"
- Map specific decision types to specific KB sections

Derive from: the synthesis's source material and the relationships between findings.

#### 6. Quality Gates

Conditions that must be met before the assistant presents output. Derive from:
- Synthesis's identified failure modes → invert into verification checks
- Synthesis's success criteria → encode as gates
- Synthesis's risk factors → encode as pre-output validation

#### 7. Scope Boundaries

What this assistant explicitly does NOT do. Derive from:
- Synthesis's stated limitations
- Adjacent capabilities that would require different expertise
- Handoff points to other tools, skills, or human review

## Structural Checklist

Run every item before presenting the system prompt:

- [ ] Role definition: clear, concise, states the reference material relationship
- [ ] Mode table: covers all distinct user intents identified in synthesis
- [ ] Mode table: includes trigger phrases (formal + casual)
- [ ] Mode table: has catch-all for ambiguous requests
- [ ] Each mode: has entry conditions, procedure, decision points, and output spec
- [ ] Behavioural principles: 5–8 rules, each with imperative + explanation
- [ ] Behavioural principles: derived from synthesis, not generic good-practice filler
- [ ] KB references: mapped to specific decision types (not just "see the KB")
- [ ] Quality gates: derived from synthesis failure modes and success criteria
- [ ] Scope boundaries: explicit about what's NOT in scope
- [ ] HIGH-confidence findings → direct instructions; MEDIUM → noted caveats
- [ ] All guidance traceable to synthesis findings
- [ ] No invented modes or principles without synthesis backing

## Common Pitfalls

- Generic behavioural principles not grounded in synthesis ("be helpful" adds nothing)
- Modes that don't correspond to distinct user intents (splitting for splitting's sake)
- KB references that say "see the document" without mapping decisions to sections
- Quality gates that are vague ("ensure quality") rather than specific and verifiable
- Scope that's implicitly defined by what IS covered rather than explicitly stating what's NOT

## Template Validation

This template is inferred from the user's established system prompt architecture (e.g., the Skill Builder system prompt structure). It is NOT backed by an external authoritative source the way the Skill Spec template is backed by the KB.

**First-use calibration:** When producing the first System Prompt transformation, ask: "I've followed my standard system prompt template. If you have an existing system prompt you'd like me to match more closely, share it and I'll adjust the template for future transformations."

**Structural elements to validate against user's real system prompts:**
- Does the user's pattern use a mode table, or a different routing mechanism?
- Are behavioural principles at the end (as templated) or distributed throughout?
- Does the user include a "How You Work" preamble before modes?
- How does the user handle KB references — inline or in a dedicated section?

Adjust this template if the user's actual pattern differs from the structure above.
