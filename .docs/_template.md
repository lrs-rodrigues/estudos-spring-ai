# Lesson: {lesson-name}

> **Concept:** {one-line description}
> **Provider:** {provider used}
> **Spring AI feature:** {specific feature explored}

---

## The concept

{2-3 paragraphs explaining the concept in plain language.
Start with WHY this concept matters, then WHAT it is.
Use an analogy if the concept is abstract.
No code here — just understanding.}

## Why it matters

{One paragraph on practical use cases.
Where would you use this in a real application?}

---

## The code

### Project structure

```
lessons/{lesson-name}/
├── pom.xml
└── src/main/
    ├── java/com/study/lesson/
    │   └── {MainClass}.java
    └── resources/
        └── application.properties
```

### Key class: {ClassName}

```java
// WHY: {explain what this block demonstrates}
{relevant code snippet — not the full file}
```

{Explanation of what this code does and why it was written this way.
Walk through the most important parts line by line if needed.}

### Configuration

```properties
# WHY: {explain what each property does}
{relevant application.properties snippet}
```

---

## How to run

### Prerequisites
- Java 25
- Maven
- {Provider} API key set as environment variable: `{ENV_VAR_NAME}`

### Steps

```bash
# 1. Navigate to the lesson directory
cd lessons/{lesson-name}

# 2. Run the lesson
mvn spring-boot:run
```

---

## What to observe

{Describe what output or behavior the student should see.
What proves the concept is working?
What should they pay attention to?}

---

## Going further

Ideas to explore after this lesson (no code provided — just directions):

- {idea 1}
- {idea 2}
- {idea 3}

---

*Lesson created: {date}*
