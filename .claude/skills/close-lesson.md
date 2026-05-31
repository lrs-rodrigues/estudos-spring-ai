# skill: close-lesson

## Trigger
user says: "close lesson {name}" or "lesson {name} is done"

## Pre-conditions
- load: .specs/lessons/{lesson-name}.ctx.md
- load: .claude/context/focus.toon
- load: .specs/SPEC.toon
- confirm .docs/lessons/{lesson-name}.md exists
- confirm lessons/{lesson-name}/ builds successfully

## Execute

### 1. Add archive header to spec
- open .specs/lessons/{lesson-name}.ctx.md
- add to frontmatter:
    archived: {date}
    status: done

### 2. Move spec to archive
- move .specs/lessons/{lesson-name}.ctx.md
       → .specs/.archive/{lesson-name}.ctx.md

## Epilogue
- SPEC.toon → move entry from [active] to [archived] with date
- focus.toon → set [active-lesson] to none
- focus.toon → clear [recently-modified] entries for this lesson
- decisions.toon → no change needed unless decisions are finalized

## After closing
The lesson is immutable. lessons/{lesson-name}/ stays as-is.
.docs/lessons/{lesson-name}.md stays as-is.
No further modifications to a closed lesson.
To revisit a concept: create a new lesson, reference the archived one in spec.
