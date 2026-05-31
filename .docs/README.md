# Study Environment — Lessons Index

A collection of independent Spring AI lessons using Spring Boot 4 and Java 25.
Each lesson explores one concept with a runnable project and documented explanation.

---

## How to use this environment

Each lesson is an independent Maven project inside `lessons/`.
Pick any lesson, configure your provider in `application.properties`, and run it.
No lesson depends on another unless explicitly noted.

### Running a lesson
```bash
cd lessons/{lesson-name}
# set your API key: export ANTHROPIC_API_KEY=sk-...
mvn spring-boot:run
```

---

## Lessons

### Active

> Lessons currently in progress — documentation may be incomplete.

| Lesson | Concept | Provider |
|--------|---------|----------|
| *(none yet)* | | |

### Completed

> Fully implemented and documented lessons.

| Lesson | Concept | Provider | Doc |
|--------|---------|----------|-----|
| chat-basic | Prompt simples usando ChatClient | deepseek | [.docs/lessons/chat-basic.md](lessons/chat-basic.md) |
| prompt-templates | Prompts reutilizáveis e parametrizados | deepseek | [.docs/lessons/prompt-templates.md](lessons/prompt-templates.md) |
| chat-streaming | Respostas em streaming (Flux) | deepseek | [.docs/lessons/chat-streaming.md](lessons/chat-streaming.md) |

---

## Providers supported

Any lesson can use any of the following providers.
Configuration is always in `application.properties` — no code changes needed to swap.

- **Anthropic Claude** — `ANTHROPIC_API_KEY`
- **OpenAI** — `OPENAI_API_KEY`
- **Ollama** — local, no key needed
- **Azure OpenAI** — `AZURE_OPENAI_API_KEY` + `AZURE_OPENAI_ENDPOINT`

---

## Adding a new lesson

Ask the agent:
> "Create a lesson about {concept} using {provider}"

The agent will create the Maven project, write the code, and generate this documentation automatically.
