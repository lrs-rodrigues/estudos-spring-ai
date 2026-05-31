---
ctx-version: 1.0
type: lesson
scope: chat-streaming
updated: 2026-05-30
load-when: implementing or documenting this lesson
tokens: ~TBD
archived: 2026-05-30
status: done
---

# Lesson: chat-streaming

## Concept
Esta lição ensina como consumir respostas de LLMs em tempo real usando o recurso de streaming do Spring AI, em oposição à chamada bloqueante clássica. O aluno verá a diferença na experiência de recebimento da resposta ao usar `stream()` em vez de `call()`, recebendo os fragmentos de texto (tokens) assim que o modelo os produz.

## Refs
- lesson-dir: lessons/chat-streaming/
- doc: .docs/lessons/chat-streaming.md

## Provider
provider: deepseek (via OpenAI compatible API)
model: deepseek-chat
config-key: spring.ai.openai.chat.options.model

## Spring AI Dependencies
- spring-ai-openai-starter

## What the code demonstrates
- Envio de uma requisição bloqueante normal (`call().content()`) para perceber a latência (espera total antes de exibir).
- Envio de uma requisição usando a API de fluxo contínuo (`stream().content()`).
- Inscrição (`subscribe`) ou bloqueio reativo (`blockLast()`) no `Flux<String>` (Project Reactor) para imprimir os tokens no console assim que chegam.
- Demonstração clara da diferença de experiência visual no console.

## Structure
MainClass: ChatStreamingApplication.java
Config: application.properties
Key beans: ChatClient

## Constraints
- NEVER: add complexity beyond the concept (ex: sem controladores webflux).
- ALWAYS: comment the WHY not just the WHAT
- ALWAYS: keep provider config in application.properties only
- MUST: garantir que a thread principal aguarde a conclusão do streaming (ex: usando `.blockLast()` no Reactor ou `CountDownLatch`).

## How to run
```bash
cd lessons/chat-streaming
# É necessário definir a variável: export DEEPSEEK_API_KEY=sk-...
mvn spring-boot:run
```

## What to observe
Ao rodar, o aluno observará duas interações. Na primeira (bloqueante), haverá um silêncio de alguns segundos até que todo o bloco de texto apareça de uma vez. Na segunda (streaming), o texto será impresso "digitando" no console em tempo real.
