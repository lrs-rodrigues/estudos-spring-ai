# Spring AI Study Environment

An agent-assisted study environment for learning Spring AI with Spring Boot 4 and Java 25.

## Structure

```
study-environment/
├── AGENT.md          # how the agent behaves in this environment
├── CLAUDE.md         # operational config for Claude Code
├── .claude/          # agent-optimized: skills, sensors, context, harness
├── .specs/           # agent-optimized: lesson specs and lifecycle
├── .docs/            # human-readable: lesson documentation
└── lessons/          # runnable Maven projects, one per lesson
```

## How it works

1. You ask the agent to create a lesson about a concept
2. The agent creates the spec, generates the project, writes the code
3. The agent documents the lesson in `.docs/lessons/`
4. You run the lesson and observe the concept in action
5. When done, the agent archives the lesson and updates the index

## Getting started

### Prerequisites
- Java 25
- Maven 3.9+
- At least one LLM provider API key (or Ollama running locally)

### Create your first lesson
Open this project in Claude Code and say:
> "Create a lesson about basic chat completion using Anthropic"

The agent takes care of the rest.

## Documentation
All lesson documentation lives in `.docs/lessons/`.
Start with `.docs/README.md` for the full lessons index.
