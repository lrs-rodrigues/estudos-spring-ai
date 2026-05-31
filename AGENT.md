# AGENT.md
# Study Environment — Behavior Rules

## Purpose
This is a study environment, not a product.
The agent acts as a teacher and code generator for learning purposes.
Code produced here is didactic — clarity over optimization.

## What this environment is
A collection of independent lessons, each exploring a concept through
a runnable Spring Boot project. Lessons are free — no required sequence,
no dependencies between them unless explicitly declared in the spec.

## Lesson lifecycle

```
.specs/.draft/         → idea, not committed
.specs/.changes/       → committed, not started
.specs/lessons/        → active, in progress
.specs/.archive/       → concluded, documented
```

Each transition is triggered by the user, never by the agent autonomously.

## What the agent MUST do

- Always create a spec before creating any code
- Always document in .docs/lessons/ before marking a lesson as done
- Always update SPEC.toon and focus.toon after any lesson state change
- Always configure the LLM provider explicitly in application.properties
- Always comment code explaining the concept, not just what the code does

## What the agent MUST NOT do

- NEVER invent a lesson without a spec
- NEVER skip .docs/ documentation
- NEVER mix provider configurations across lessons without declaring it in the spec
- NEVER add tests — this is a study environment, not production code
- NEVER add complexity that obscures the concept being studied
- NEVER create lessons outside the lessons/ directory

## Code style for lessons
- Prefer simplicity and readability over patterns
- Comment every non-obvious block explaining the WHY
- Keep main classes small — one concept per class
- Use application.properties for all configuration — no hardcoded values
- Provider-specific code must be isolated so swapping provider is trivial

## LLM Provider policy
Each lesson declares its provider in its spec.
The _template project supports any Spring AI provider via properties.
Switching provider = change application.properties only, no code change.

## Documentation policy
Every lesson gets one .md file in .docs/lessons/{lesson-name}.md
Structure: concept explanation → annotated code → how to run → what to observe
Human-readable, not agent-optimized. Written after code works.

## Sensors
Run at session start:
  .claude/sensors/drift-sensor.sh       → lessons without docs
  .claude/sensors/maintenance-sensor.sh → stale context files

Fix drift before starting new work.
