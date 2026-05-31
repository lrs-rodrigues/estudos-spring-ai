package com.study.lesson;

import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.Bean;
import org.springframework.ai.chat.client.ChatClient;

@SpringBootApplication
public class ChatBasicApplication {

    public static void main(String[] args) {
        SpringApplication.run(ChatBasicApplication.class, args);
    }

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
}
