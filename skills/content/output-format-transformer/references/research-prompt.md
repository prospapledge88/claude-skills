# Format: Deep Research Prompt

> Your goal: transform synthesis findings — specifically the identified GAPS, LOW-confidence areas, and unresolved questions — into a self-contained research brief that a separate Claude instance can execute without additional context. The research prompt should fill the holes the synthesis revealed, not re-investigate what's already been synthesised.

## Key Distinction

This format transforms findings INTO a research prompt. It is NOT creating a research prompt from scratch (that's the deep-research-prompt-writer skill). The input here is a completed synthesis with identified gaps. The output targets those specific gaps.

## Template Structure

### Required Sections (in order)

#### 1. Research Goal (2–3 sentences)

- What this research pass should achieve — framed as filling specific gaps from the prior synthesis
- What the research will be used for downstream (so the executing instance can calibrate depth and breadth)
- Derive from: synthesis's stated limitations, unresolved questions, and "further research needed" notes

#### 2. Context the Executing Instance Needs

The executing Claude instance has no conversation history. Provide:

- **Domain context:** 2–3 sentences on the subject area (enough to search effectively, not a full briefing)
- **What's already known:** Compressed summary of HIGH-confidence findings from the synthesis (so the research pass doesn't duplicate completed work)
- **What's specifically NOT known:** The gaps this research should fill

Keep context minimal — just enough to search effectively. Long context briefs waste the executing instance's context window.

#### 3. Weighted Research Sections

Break the research into 3–5 sections, each targeting a specific gap. For each section:

- **Section title** — specific question or topic
- **Weight** — percentage of effort to allocate (must sum to 100%)
- **Why this matters** — which synthesis gap or uncertainty this addresses
- **Sub-questions** (2–4 per section) — specific, searchable questions
- **Source guidance** — what types of sources would be most valuable (academic, practitioner, official docs, case studies)
- **What "good enough" looks like** — when to stop researching this section

Derive weights from: the synthesis's confidence gaps. Largest weights → areas where the synthesis had lowest confidence or highest impact uncertainty. Don't weight all sections equally unless gaps are genuinely equivalent.

#### 4. Output Requirements

What the research output should contain:

- **Format:** Structured findings per section (not a narrative essay)
- **Per finding:** Claim + evidence source + confidence assessment
- **Required:** Explicit "I couldn't find" notes for questions that remain unanswered (prevents the illusion of completeness)
- **Scope discipline:** Stay within the defined sections. If the research reveals an adjacent important topic not in the brief, note it as "out of scope but potentially relevant" rather than pursuing it

#### 5. Anti-Patterns to Avoid

Specific instructions for the executing instance:

- Do not re-research topics already covered in the "what's already known" section
- Do not substitute quantity of sources for quality — 3 strong sources beat 10 weak ones
- Do not present low-confidence findings without flagging them
- Do not expand scope beyond the defined sections without flagging the scope change

## Structural Checklist

Run every item before presenting the research prompt:

- [ ] Research goal: states what gaps this fills and what the output will be used for
- [ ] Context: provides domain, known findings, and specific unknowns
- [ ] Context is minimal (not a full synthesis summary — just enough to search effectively)
- [ ] 3–5 weighted research sections targeting specific synthesis gaps
- [ ] Weights sum to 100% and reflect relative importance of gaps
- [ ] Each section has: title, weight, why-it-matters, sub-questions, source guidance, "good enough" criteria
- [ ] Sub-questions are specific and searchable (not vague directions)
- [ ] Output requirements specify format, per-finding structure, and "couldn't find" notes
- [ ] Anti-patterns section included to prevent scope drift and false completeness
- [ ] All sections derived from synthesis gaps (not from general curiosity about the domain)
- [ ] The prompt is self-contained — executable without conversation history

## Common Pitfalls

- Re-researching what the synthesis already covers with HIGH confidence (wastes the research pass)
- Vague sub-questions ("learn more about X") instead of specific searchable questions ("What is the failure rate of X when applied to Y?")
- Equal-weight sections when the synthesis clearly indicated some gaps matter more than others
- Missing the "what's already known" section — causes the executing instance to duplicate completed work
- Scope that's too broad for a single research pass — better to target 3 deep gaps than 8 shallow ones
- No "good enough" criteria — the executing instance won't know when to stop

## Template Validation

This template is designed to complement the deep-research-prompt-writer skill. The key distinction: deep-research-prompt-writer creates prompts from scratch or from a brief. This format transforms existing synthesis gaps into targeted follow-up prompts.

**First-use calibration:** When producing the first Research Prompt transformation, ask: "Does this structure match the research prompts you've been creating with deep-research-prompt-writer? I want the output to be compatible with your existing research workflow."

**Key structural choices that may vary by user preference:**
- Number of research sections: template says 3–5 — user's deep research feature may handle more or fewer effectively
- Weight granularity: template uses percentages — user may prefer priority tiers (High/Medium/Low)
- "Good enough" criteria: template includes these per-section — user may prefer a single overall completion standard
- Anti-patterns section: template includes this — user may have standardised anti-patterns in their deep-research-prompt-writer skill already (avoid duplication)
