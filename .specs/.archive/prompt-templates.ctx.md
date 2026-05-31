---
ctx-version: 1.0
type: lesson
scope: prompt-templates
updated: 2026-05-30
load-when: implementing or documenting this lesson
tokens: ~TBD
archived: 2026-05-30
status: done
---

# Lesson: prompt-templates

## Concept
Esta lição demonstra como usar `PromptTemplate` do Spring AI para criar prompts parametrizados e reutilizáveis. O aluno deve entender como externalizar a estrutura de uma requisição e injetar variáveis (placeholders) dinamicamente antes de enviar ao LLM, eliminando a necessidade de concatenação manual e propensa a erros de strings no Java.

## Refs
- lesson-dir: lessons/prompt-templates/
- doc: .docs/lessons/prompt-templates.md
- spring-ai-docs: https://docs.spring.io/spring-ai/reference/api/prompt-template.html

## Provider
provider: deepseek (via OpenAI compatible API)
model: deepseek-chat
config-key: spring.ai.openai.chat.options.model

## Spring AI Dependencies
- spring-ai-openai-starter

## What the code demonstrates
- Definição de uma string de template com placeholders no formato `{variavel}`.
- Criação de um objeto `PromptTemplate`.
- Renderização do prompt substituindo os placeholders por valores de um `Map`.
- Envio do prompt gerado ao LLM através do `ChatClient`.

## Structure
MainClass: PromptTemplatesApplication.java
Config: application.properties
Key beans: ChatClient

## Constraints
- NEVER: add complexity beyond the concept
- ALWAYS: comment the WHY not just the WHAT
- ALWAYS: keep provider config in application.properties only

## How to run
```bash
cd lessons/prompt-templates
mvn spring-boot:run
```

## What to observe
A aplicação iniciará e o `CommandLineRunner` irá renderizar um template passando parâmetros (por exemplo, pedindo ao LLM para agir como um "Especialista" sobre determinado "Assunto"). A resposta gerada a partir desse template preenchido será exibida no console.
