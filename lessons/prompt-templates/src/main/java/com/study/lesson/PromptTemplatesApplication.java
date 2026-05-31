package com.study.lesson;

import java.util.Map;

import org.springframework.ai.chat.client.ChatClient;
import org.springframework.ai.chat.prompt.Prompt;
import org.springframework.ai.chat.prompt.PromptTemplate;
import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.Bean;

@SpringBootApplication
public class PromptTemplatesApplication {

    public static void main(String[] args) {
        SpringApplication.run(PromptTemplatesApplication.class, args);
    }

    // WHY: Assim como na lição anterior, injetamos o ChatClient para fazer requisições.
    @Bean
    public ChatClient chatClient(ChatClient.Builder builder) {
        return builder.build();
    }

    // WHY: CommandLineRunner é usado para testarmos nosso código no start da aplicação.
    @Bean
    public CommandLineRunner run(ChatClient chatClient) {
        return args -> {
            System.out.println("Criando template de prompt...");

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

            System.out.println("Resposta do LLM:\n" + resposta);
        };
    }
}
