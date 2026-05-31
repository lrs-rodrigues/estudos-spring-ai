# CLAUDE.md
# Study Environment — Claude Operational Config

## Commands

```bash
# build a lesson
cd lessons/{lesson-name} && mvn clean package -q

# run a lesson
cd lessons/{lesson-name} && mvn spring-boot:run

# build all lessons
find lessons/ -name "pom.xml" -not -path "*/_template/*" \
  -execdir mvn clean package -q \;

# run sensors
bash .claude/sensors/drift-sensor.sh
bash .claude/sensors/maintenance-sensor.sh
```

## Session start protocol

1. run drift-sensor.sh → read output
2. run maintenance-sensor.sh → read output
3. fix any drift or maintenance issues before new work
4. load: .specs/SPEC.toon
5. load: .claude/context/focus.toon
6. proceed with requested task

## Context loading by task

### create new lesson
load:
  - .specs/SPEC.toon
  - .claude/skills/create-lesson.md
  - .specs/lessons/_template.ctx.md

### document a lesson
load:
  - .specs/lessons/{lesson-name}.ctx.md
  - .claude/skills/document-lesson.md
  - .docs/_template.md

### close a lesson
load:
  - .specs/lessons/{lesson-name}.ctx.md
  - .claude/skills/close-lesson.md
  - .claude/context/focus.toon
  - .specs/SPEC.toon

### any task
load:
  - .claude/context/focus.toon     (always)
  - .specs/SPEC.toon               (always)

## Format contract
- .toon  → structured data, indexes, context state
- .ctx.md → rules, constraints, lesson specs (agent-optimized)
- .md    → human documentation only, never load as agent context

## Never load
- .docs/**/*.md into agent context (human-only)
- full Maven build logs (use harness output only)
- multiple lesson specs at once (one lesson per session)
