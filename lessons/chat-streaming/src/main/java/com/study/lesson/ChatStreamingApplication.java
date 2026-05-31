package com.study.lesson;

import org.springframework.ai.chat.client.ChatClient;
import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.Bean;

import reactor.core.publisher.Flux;

@SpringBootApplication
public class ChatStreamingApplication {

    public static void main(String[] args) {
        SpringApplication.run(ChatStreamingApplication.class, args);
    }

    @Bean
    public ChatClient chatClient(ChatClient.Builder builder) {
        return builder.build();
    }

    @Bean
    public CommandLineRunner run(ChatClient chatClient) {
        return args -> {
            String prompt = "Conte uma história bem curta (3 parágrafos) sobre um robô que aprendeu a programar Java.";

            System.out.println("=========================================");
            System.out.println("1. CHAMADA BLOQUEANTE (call)");
            System.out.println("=========================================");
            System.out.println("Aguardando toda a resposta (isso pode demorar)...\n");

            // WHY: .call() bloqueia a thread até o modelo terminar a geração completa.
            String respostaBloqueante = chatClient.prompt(prompt)
                                                  .call()
                                                  .content();
            
            System.out.println(respostaBloqueante);
            System.out.println("\n-----------------------------------------\n");

            System.out.println("=========================================");
            System.out.println("2. CHAMADA EM STREAMING (stream)");
            System.out.println("=========================================");
            System.out.println("Recebendo tokens em tempo real:\n");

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

            System.out.println("\n\n[Fim do Streaming]");
        };
    }
}
