# skill: generate-ctx
# Load when: creating any new .ctx.md file

## Required frontmatter (YAML)
---
ctx-version: 1.0
type: [architecture | feature | contract | module | sprint | issues]
scope: [domain name, module name, or global]
updated: YYYY-MM-DD
load-when: [specific trigger — be precise]
do-not-load-when: [optional]
tokens: ~N
---

## Sections by type

### feature
- Refs: depends-on, implemented-in (fill after), tested-by (fill after)
- Rules: business rules — one line each, present tense, absolute
- Structure: Input / Output / Ports-out / Exceptions
- Constraints: NEVER and ALWAYS pairs
- Acceptance: given {context} → {result}

### architecture
- Rules: one line per rule, imperative
- Structure: ASCII diagram of layers/flow
- Constraints: NEVER and ALWAYS pairs

### module
- Structure: what lives here and where
- Refs: depends-on, NEVER depends-on
- Constraints: NEVER and ALWAYS pairs

### contract
- Type, Base Path, Endpoints, Key Rules, Error Codes, Constraints

### sprint / issues
- In Progress, Done, Out of Scope, Constraints, Notes

## Quality rules
- Max 150 lines — split if larger
- Every line is a fact or rule — no narrative
- Imperative mood: "emit event", not "you should emit event"
- No "generally", "usually", "might" — be absolute
- After creating: add entry to .claude/ctx-index.md
- Run ctx-validate.sh to verify schema
