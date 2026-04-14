---
name: ux-docs-author
description: Generate and maintain Essential UX & Design Documentation for PledgeUp mobile app. Use when creating, updating, or auditing UX documentation including design systems, personas, journey maps, accessibility guidelines, usability playbooks, design principles, brand/tone guidelines, ethical design guidelines, or UX vision statements. Triggers include "create persona", "update design system", "write journey map", "audit accessibility", "draft design principles", "UX docs", "usability playbook", or any request involving PledgeUp UX knowledge base documentation.
---

# UX Docs Author

Generate and maintain agent-ingestible UX & Design documentation for PledgeUp.

## Target Structure

All generated docs go to `pledgeup-ux-kb/`:

```
pledgeup-ux-kb/
├── INDEX.md
├── design-system/
├── personas/
├── journeys/
├── accessibility/
├── research-playbook/
└── philosophy/
```

## Document Types

### Essential UX & Design (A)
| Doc | Template | Target Path |
|-----|----------|-------------|
| Design System | `templates/design-system.md` | `design-system/` |
| Persona Profiles | `templates/persona.md` | `personas/` |
| Journey Maps | `templates/journey-map.md` | `journeys/` |
| Accessibility Guidelines | `templates/accessibility.md` | `accessibility/` |
| Usability Testing Playbook | `templates/usability-playbook.md` | `research-playbook/` |

### Philosophy (B)
| Doc | Template | Target Path |
|-----|----------|-------------|
| Design Principles | `templates/design-principles.md` | `philosophy/` |
| Brand & Tone of Voice | `templates/brand-tone.md` | `philosophy/` |
| Ethical Design Guidelines | `templates/ethical-design.md` | `philosophy/` |
| UX Manifesto | `templates/ux-manifesto.md` | `philosophy/` |

## Workflow Commands

### Create New Document
1. Read appropriate template from `templates/`
2. Ask for required inputs ONLY if not inferrable
3. Generate doc with all sections filled
4. Include Review Checklist and Change Log
5. Save to target path

### Update Existing Document
1. Read current doc
2. Identify section(s) to update
3. Preserve Change Log history
4. Add new Change Log entry with date + summary
5. Re-run Review Checklist

### Run Audit
1. Read existing doc
2. Compare against template structure
3. Flag missing/incomplete sections
4. Append "Audit Findings" section with:
   - Date
   - Gaps found
   - Recommended TODOs (Linear/Jira-ready format)

## Output Standards

All generated content must be:
- **Agent-ingestible**: Clear sections, consistent headings, explicit fields
- **Structured**: Use tables, lists, code blocks appropriately
- **Actionable**: Include Review Checklist at end
- **Traceable**: Include Change Log block

### Placeholder Format
When data is missing, use: `[[PLACEHOLDER: description of needed info]]`

### Change Log Format
```markdown
## Change Log
| Date | Author | Summary |
|------|--------|---------|
| YYYY-MM-DD | Name/Agent | Brief description |
```

### Review Checklist Format
```markdown
## Review Checklist
- [ ] All required sections present
- [ ] No empty placeholders remain
- [ ] Examples provided where applicable
- [ ] Cross-references to related docs included
- [ ] Terminology consistent with design system
```

## Agent Instructions

When updating any doc:
1. Never delete existing Change Log entries
2. Always add new entry when making changes
3. Preserve user-added content outside template sections
4. Flag conflicts rather than overwriting
5. Propose TODOs as actionable items with severity

## Examples

See `examples/` for filled samples:
- `design-principles.example.md` - Complete design principles for PledgeUp
- `persona.example.md` - Sample persona profile
