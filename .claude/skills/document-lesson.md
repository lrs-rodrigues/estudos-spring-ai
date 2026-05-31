# skill: document-lesson

## Trigger
user says: "document lesson {name}" or as epilogue of create-lesson

## Pre-conditions
- load: .specs/lessons/{lesson-name}.ctx.md
- load: .docs/_template.md
- lesson code must exist and run successfully before documenting

## Execute

### 1. Read lesson code
- read all files in lessons/{lesson-name}/src/main/java/
- read lessons/{lesson-name}/src/main/resources/application.properties
- understand what the code demonstrates before writing

### 2. Create documentation
- create .docs/lessons/{lesson-name}.md from _template.md
- fill sections:
    Concept:     explain the concept in plain language, no jargon without definition
    Why it matters: one paragraph on practical use cases
    The code:    walk through key classes with inline code snippets and comments
    Configuration: show application.properties with explanation of each key
    How to run:  exact commands to run the lesson
    What to observe: what output proves the concept is working
    Going further: 2-3 suggestions for what to explore next (no code, just ideas)

### 3. Update docs index
- open .docs/README.md
- add entry for this lesson in the appropriate section

## Code snippets in docs
- include only the most relevant parts, not full files
- every snippet has a comment explaining the concept
- format: ```java with language tag always

## Writing style
- write for someone learning, not for someone reviewing
- explain WHY before HOW
- use analogies when introducing abstract concepts
- keep paragraphs short — 3-4 lines max

## Epilogue
- focus.toon → add .docs/lessons/{lesson-name}.md to [recently-modified]
- SPEC.toon → no change needed (doc is part of active lesson)
