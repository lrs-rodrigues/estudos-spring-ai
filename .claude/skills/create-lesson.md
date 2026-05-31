# skill: create-lesson

## Trigger
user says: "create lesson about {concept}" or "new lesson: {name}"

## Pre-conditions
- load: .specs/SPEC.toon
- load: .specs/lessons/_template.ctx.md
- load: .claude/context/focus.toon
- confirm lesson name follows pattern: {topic}-{subtopic} (e.g. chat-basic, embeddings-similarity)

## Execute

### 1. Create spec
- copy .specs/lessons/_template.ctx.md
- save as .specs/.changes/{lesson-name}.ctx.md
- fill all fields: concept, provider, dependencies, structure, constraints

### 2. Create Maven project
- copy lessons/_template/ → lessons/{lesson-name}/
- update pom.xml:
    <artifactId>lesson-{lesson-name}</artifactId>
    <name>Lesson: {concept}</name>
- update application.properties with correct provider config
- rename LessonApplication.java if needed

### 3. Generate lesson code
- create concept-specific classes in src/main/java/com/study/lesson/
- comment every non-obvious block with // WHY: {explanation}
- keep it simple — one concept, one main class, minimal supporting code
- all config in application.properties, nothing hardcoded

### 4. Promote spec to active
- move .specs/.changes/{lesson-name}.ctx.md → .specs/lessons/{lesson-name}.ctx.md

## Epilogue
- SPEC.toon → add entry to [active] with status and provider
- focus.toon → set [active-lesson] to {lesson-name}
- focus.toon → add new files to [recently-modified]
- decisions.toon → register any design decision made

## Naming conventions
lesson dir:  lessons/{topic}-{subtopic}/
spec file:   .specs/lessons/{topic}-{subtopic}.ctx.md
doc file:    .docs/lessons/{topic}-{subtopic}.md
main class:  {Topic}{Subtopic}Application.java or {Topic}Example.java
