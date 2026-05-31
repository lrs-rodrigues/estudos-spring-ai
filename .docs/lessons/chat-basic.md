# Lesson: chat-basic

> **Concept:** Enviar um prompt simples para um LLM e receber a resposta.
> **Provider:** deepseek
> **Spring AI feature:** ChatClient síncrono

---

## The concept

O Spring AI abstrai a comunicação com diversos modelos de Inteligência Artificial usando a interface `ChatClient`. Em vez de fazer requisições HTTP manuais lidando com detalhes específicos da API de cada provedor (como headers, serialização JSON e endpoints específicos), você utiliza uma API fluente padrão.

Isso significa que você pode focar no que deseja perguntar ao LLM. Quando utilizamos a chamada mais básica síncrona, enviamos um prompt (a pergunta) e a execução da nossa aplicação fica bloqueada aguardando até que o modelo processe a requisição e devolva o texto completo da resposta.

## Why it matters

Em aplicações do mundo real, muitas vezes precisamos de respostas diretas do modelo para compor uma funcionalidade simples, como traduzir um texto, gerar um pequeno resumo ou classificar uma intenção do usuário antes de processar um comando. Ter um cliente unificado (como o `ChatClient`) permite que você troque de provedor (ex: de Deepseek para OpenAI) sem alterar nenhuma linha de código Java, apenas configurações externas.

---

## The code

### Project structure

```
lessons/chat-basic/
├── pom.xml
└── src/main/
    ├── java/com/study/lesson/
    │   └── ChatBasicApplication.java
    └── resources/
        └── application.properties
```

### Key class: ChatBasicApplication

```java
    // WHY: Injetamos o ChatClient.Builder para construir a instância do ChatClient.
    // O Spring AI autoconfigura o Builder com as propriedades de application.properties.
    @Bean
    public ChatClient chatClient(ChatClient.Builder builder) {
        return builder.build();
    }

    // WHY: Usamos CommandLineRunner para executar o código assim que a aplicação iniciar.
    // Assim não precisamos criar controladores web ou testes para rodar o código.
    @Bean
    public CommandLineRunner run(ChatClient chatClient) {
        return args -> {
            System.out.println("Enviando prompt para o LLM...");
            
            // WHY: O método prompt() inicia a construção de uma requisição (fluent API).
            // O método call() executa a chamada de forma síncrona.
            // O método content() extrai apenas o texto da resposta retornada pelo modelo.
            String response = chatClient.prompt("Me conte uma piada curta de programador.")
                                        .call()
                                        .content();
                                        
            System.out.println("\nResposta do LLM:\n" + response);
        };
    }
```

O código foca na simplicidade. Criamos a instância do `ChatClient` a partir do `Builder` que o Spring injeta para nós já pré-configurado. Depois, através de um `CommandLineRunner` (que executa assim que a aplicação sobe), montamos nossa requisição usando a API fluente (`prompt().call().content()`) e imprimimos o resultado.

### Configuration

```properties
# Configure o provider OpenAI para apontar para a API do Deepseek
# WHY: A Deepseek expõe uma API 100% compatível com a API da OpenAI.
# Alterando o base-url, podemos usar a biblioteca da OpenAI para interagir com o Deepseek.
spring.ai.openai.base-url=https://api.deepseek.com

# WHY: A chave de API é injetada via variável de ambiente. 
# Nunca hardcodar credenciais no código-fonte.
spring.ai.openai.api-key=${DEEPSEEK_API_KEY}

# WHY: Especifica o modelo que a API do Deepseek vai processar (deepseek-chat para chat).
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
cd lessons/chat-basic

# 2. Execute a lição
mvn spring-boot:run
```

---

## What to observe

A aplicação iniciará o servidor embutido do Spring Boot e executará o nosso código. Você deverá notar que a mensagem `"Enviando prompt para o LLM..."` é impressa, e a aplicação parece "pausar" por alguns segundos. Isso ocorre porque o método `.call()` é bloqueante e aguarda a resposta da API do Deepseek.
Em seguida, a resposta da IA (a piada gerada) será impressa no console e a aplicação continuará rodando aguardando o encerramento manual.

---

## Going further

Ideas to explore after this lesson (no code provided — just directions):

- Descubra como receber a resposta por partes (streaming) para que o usuário não precise esperar toda a requisição acabar para começar a ler.
- Explore como adicionar um "System Prompt" para dar uma persona ao modelo antes de enviar o seu prompt real.
- Tente alterar o provedor no `pom.xml` e no `application.properties` (ex: usar o Ollama local) para ver que o código Java não muda em nada.

---

*Lesson created: 2026-05-30*
