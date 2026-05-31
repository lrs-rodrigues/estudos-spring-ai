# Lesson: chat-streaming

> **Concept:** Respostas em streaming com ChatClient.
> **Provider:** deepseek
> **Spring AI feature:** `stream().content()` (Flux)

---

## The concept

Ao fazer uma requisição para um modelo de linguagem, a geração da resposta pode levar vários segundos, dependendo do tamanho do texto. Na abordagem clássica (chamada bloqueante), a aplicação e o usuário precisam esperar o LLM terminar completamente a frase antes de receber qualquer dado. 

Com o **streaming**, o LLM envia a resposta aos poucos (token a token). O Spring AI abstrai isso usando o Project Reactor (`Flux`), permitindo que a aplicação consuma e reaja a cada pedaço de texto assim que ele chega. Isso melhora drasticamente a percepção de performance (latência) para o usuário final, pois ele começa a ler a resposta instantaneamente.

## When to use `.call()` vs `.stream()`

### Quando usar `.call()` (Bloqueante)
- **Extração de Dados / Integrações:** Quando a sua aplicação vai ler o dado e tomar uma decisão sistêmica (ex: classificar um texto, extrair um JSON, mapear para um objeto Java via _Structured Output_). O usuário final não está esperando na tela para ler o texto.
- **Tarefas em background:** Processamento em lote (batch), traduções ou sumários rodando de forma assíncrona sem interface direta.
- **Respostas muito curtas:** Casos onde a resposta é esperada em milissegundos (como uma simples resposta "SIM" ou "NÃO").

### Quando usar `.stream()` (Fluxo contínuo)
- **Interfaces com o usuário (Chat UI):** Quando o resultado for exibido diretamente para um humano (como no ChatGPT). O efeito de "digitação" reduz a percepção de lentidão e retém a atenção do usuário enquanto o modelo gera o resto.
- **Respostas muito longas:** Geração de artigos, código ou histórias, onde esperar a resposta completa geraria um *timeout* na conexão HTTP ou uma péssima UX.

---

## The code

### Project structure

```
lessons/chat-streaming/
├── pom.xml
└── src/main/
    ├── java/com/study/lesson/
    │   └── ChatStreamingApplication.java
    └── resources/
        └── application.properties
```

### Key class: ChatStreamingApplication

```java
            // 1. CHAMADA BLOQUEANTE
            // WHY: .call() bloqueia a thread até o modelo terminar a geração completa.
            String respostaBloqueante = chatClient.prompt(prompt)
                                                  .call()
                                                  .content();
            
            // 2. CHAMADA EM STREAMING
            // WHY: .stream() retorna um Flux do Reactor, que é uma stream assíncrona de dados.
            // Conforme o LLM gera os tokens, o Spring repassa imediatamente pra nós.
            Flux<String> respostaStreaming = chatClient.prompt(prompt)
                                                       .stream()
                                                       .content();

            // WHY: Para imprimir cada token no console sem pular linha, usamos System.out.print.
            // Usamos blockLast() no final para garantir que o CommandLineRunner (e a aplicação) 
            // não encerre antes de o Flux terminar completamente o envio dos dados.
            respostaStreaming.doOnNext(token -> System.out.print(token))
                             .blockLast();
```

A diferença fundamental na API é trocar o `.call()` por `.stream()`. A partir daí, em vez de uma `String`, você recebe um publicador reativo (`Flux<String>`) e passa a programar de forma assíncrona/reativa (ex: usando `.doOnNext()`).

### Configuration

```properties
spring.application.name=lesson-chat-streaming
spring.ai.openai.base-url=https://api.deepseek.com
spring.ai.openai.api-key=${DEEPSEEK_API_KEY}
spring.ai.openai.chat.options.model=deepseek-chat
```

---

## How to run

### Prerequisites
- Java 25
- Maven
- Chave de API definida como variável de ambiente: `DEEPSEEK_API_KEY`

### Steps

```bash
cd lessons/chat-streaming
mvn spring-boot:run
```

## What to observe

Na execução do programa, você perceberá que a primeira requisição vai travar o terminal por alguns segundos e, de repente, exibir 3 parágrafos de uma vez. Na segunda requisição (streaming), a resposta começa a surgir na tela palavra por palavra quase imediatamente, mostrando claramente o benefício da abordagem fluida.

---

*Lesson created: 2026-05-30*
