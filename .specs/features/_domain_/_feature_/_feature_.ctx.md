---
ctx-version: 1.0
type: feature
scope: {domain-name}
updated: YYYY-MM-DD
load-when: implementing or testing {feature name}
tokens: ~NNN
---

# {Feature Name}

## Refs
- depends-on: .specs/architecture/hexagonal.ctx.md
- implemented-in: (fill after implementation)
- tested-by: (fill after implementation)

## Rules
- {business rule 1 — one line, present tense, absolute}
- {business rule 2}
- {business rule 3}

## Structure
Input:      {Action}{Entity}Command({field}: {type})
Output:     {return type}
Ports-out:  {Entity}Repository, {Entity}Publisher
Exceptions: {ConditionA}Exception, {ConditionB}Exception

## Constraints
- NEVER: {what agent must not generate for this feature}
- ALWAYS: {what agent must always do}

## Acceptance
- given {positive context} → {expected result}
- given {negative context 1} → {ExceptionClass}
- given {negative context 2} → {ExceptionClass}
- given {edge case} → {expected behavior}
