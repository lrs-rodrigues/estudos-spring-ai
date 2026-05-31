# Lesson: prompt-templates

> **Concept:** Criar prompts reutilizáveis e parametrizados com `PromptTemplate`.
> **Provider:** deepseek
> **Spring AI feature:** PromptTemplate

---

## The concept

Em vez de concatenar strings manualmente em Java para montar as perguntas enviadas para a IA (o que é propenso a erros de sintaxe e pode permitir vulnerabilidades de injeção), o Spring AI oferece o `PromptTemplate`. 

Com ele, você externaliza a estrutura do texto usando _placeholders_ demarcados por chaves (ex: `{variavel}`). No momento de enviar a requisição, basta injetar um dicionário (`Map`) contendo os valores para esses _placeholders_. O Spring se encarrega de renderizar o prompt corretamente e de forma segura.

## Why it matters

Em sistemas reais, os prompts costumam ser longos e estruturados (ex: instruções de sistema, contexto recuperado de um banco de dados, histórico do usuário). Manter templates limpos e parametrizados facilita a leitura, a manutenção e permite até mesmo externalizar o texto do prompt em arquivos de recurso (`.st` - StringTemplate) separados do código Java. Assim, engenheiros de prompt podem iterar no texto sem precisar recompilar a aplicação.

---

## The code

### Project structure

```
lessons/prompt-templates/
├── pom.xml
└── src/main/
    ├── java/com/study/lesson/
    │   └── PromptTemplatesApplication.java
    └── resources/
        └── application.properties
```

### Key class: PromptTemplatesApplication

```java
            // WHY: Usamos PromptTemplate para separar o texto base dos dados dinâmicos.
            // O formato {variavel} indica um placeholder que será preenchido depois.
            // Isso previne injeção de prompt e evita concatenações manuais propensas a erros.
            String templateText = "Aja como um especialista em {assunto}. " +
                                  "Me explique o que é {conceito} em no máximo 2 frases.";
            PromptTemplate template = new PromptTemplate(templateText);

            // WHY: Passamos os valores reais usando um Map, onde a chave é o nome do placeholder.
            Map<String, Object> parametros = Map.of(
                "assunto", "Física Quântica",
                "conceito", "Emaranhamento Quântico"
            );

            // WHY: O método create() do PromptTemplate gera o Prompt final preenchido.
            Prompt promptFinal = template.create(parametros);

            System.out.println("Prompt gerado: " + promptFinal.getContents());
            System.out.println("Enviando para o LLM...\n");

            // WHY: Passamos o objeto Prompt diretamente para a fluent API do ChatClient.
            String resposta = chatClient.prompt(promptFinal)
                                        .call()
                                        .content();
```

O fluxo consiste em três etapas simples: definir o template em texto com placeholders, mapear os valores para as chaves no `Map` e gerar o `Prompt` final com a instrução `create()`. Em seguida, passamos esse objeto `Prompt` preenchido diretamente para `chatClient.prompt()`.

### Configuration

```properties
spring.application.name=lesson-prompt-templates

# Configure o provider OpenAI para apontar para a API do Deepseek
spring.ai.openai.base-url=https://api.deepseek.com
spring.ai.openai.api-key=${DEEPSEEK_API_KEY}
spring.ai.openai.chat.options.model=deepseek-chat
```

---

## How to run

### Prerequisites
- Java 25
- Maven
- Chave de API da Deepseek definida como variável de ambiente: `DEEPSEEK_API_KEY`

### Steps

```bash
# 1. Navegue até o diretório da lição
cd lessons/prompt-templates

# 2. Execute a lição
mvn spring-boot:run
```

---

## What to observe

A aplicação imprimirá primeiro o "Prompt gerado" com os valores substituídos. Você verá que `{assunto}` foi trocado por `Física Quântica` e `{conceito}` por `Emaranhamento Quântico`.
Em seguida, o LLM retornará a explicação baseada no prompt exato que foi montado e o texto final será impresso no console.

---

## Going further

Ideas to explore after this lesson (no code provided — just directions):

- Pesquise como carregar o texto do `PromptTemplate` a partir de um arquivo físico de resource (ex: `classpath:/prompts/meu-prompt.st`) usando a anotação `@Value` ou a interface `Resource`.
- Experimente utilizar Listas ou coleções como parâmetros no Map para ver como eles são renderizados num template.

---

*Lesson created: 2026-05-30*
