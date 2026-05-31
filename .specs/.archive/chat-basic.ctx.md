---
ctx-version: 1.0
type: lesson
scope: chat-basic
updated: 2026-05-30
load-when: implementing or documenting this lesson
tokens: ~TBD
archived: 2026-05-30
status: done
---

# Lesson: chat-basic

## Concept
Esta lição demonstra como enviar um prompt simples para um LLM e receber uma resposta usando o `ChatClient` do Spring AI. O aluno deve entender como o Spring AI abstrai a comunicação com provedores de IA, a injeção do `ChatClient.Builder` e como realizar uma chamada síncrona básica (request/response).

## Refs
- lesson-dir: lessons/chat-basic/
- doc: .docs/lessons/chat-basic.md
- spring-ai-docs: https://docs.spring.io/spring-ai/reference/api/chatclient.html

## Provider
provider: deepseek (via OpenAI compatible API)
model: deepseek-chat
config-key: spring.ai.openai.chat.options.model

## Spring AI Dependencies
- spring-ai-openai-starter

## What the code demonstrates
- Criação e injeção do `ChatClient` usando `ChatClient.Builder`.
- Execução de uma requisição simples usando a API fluente: `chatClient.prompt().call().content()`.
- Configuração de um provedor customizado (Deepseek) usando as propriedades do OpenAI Starter.

## Structure
MainClass: ChatBasicApplication.java
Config: application.properties
Key beans: ChatClient

## Constraints
- NEVER: add complexity beyond the concept
- ALWAYS: comment the WHY not just the WHAT
- ALWAYS: keep provider config in application.properties only

## How to run
```bash
cd lessons/chat-basic
mvn spring-boot:run
```

## What to observe
A aplicação iniciará, executará o bean `CommandLineRunner` que envia uma pergunta simples ao LLM (ex: "Me conte uma piada curta"), imprimirá a resposta no console e a execução será encerrada.
