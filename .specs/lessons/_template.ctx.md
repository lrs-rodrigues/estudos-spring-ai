---
ctx-version: 1.0
type: lesson
scope: {lesson-name}
updated: YYYY-MM-DD
load-when: implementing or documenting this lesson
tokens: ~TBD
---

# Lesson: {lesson-name}

## Concept
{one paragraph describing the concept being studied}
{what the student should understand after this lesson}

## Refs
- lesson-dir: lessons/{lesson-name}/
- doc: .docs/lessons/{lesson-name}.md
- spring-ai-docs: {relevant Spring AI docs URL}

## Provider
provider: {anthropic | openai | ollama | azure-openai}
model: {model name}
config-key: {spring.ai.{provider}.chat.options.model}

## Spring AI Dependencies
- {spring-ai-starter or specific dependency used}

## What the code demonstrates
- {specific class or feature explored}
- {specific Spring AI concept shown}

## Structure
MainClass: {ClassName}.java
Config: application.properties
Key beans: {list of Spring beans created}

## Constraints
- NEVER: add complexity beyond the concept
- ALWAYS: comment the WHY not just the WHAT
- ALWAYS: keep provider config in application.properties only

## How to run
```bash
cd lessons/{lesson-name}
mvn spring-boot:run
```

## What to observe
{what output or behavior demonstrates the concept working}
