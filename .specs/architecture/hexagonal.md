# Hexagonal Architecture

## Objetivo
Isolar completamente o domínio de negócio de detalhes de infraestrutura.
O domínio deve ser testável sem banco de dados, sem rede e sem framework.

## Camadas

### domain/
Núcleo do sistema: entidades, value objects, ports (interfaces), exceções.
Não conhece Spring, JPA, Kafka, nem qualquer framework externo.
Muda apenas quando regras de negócio mudam.

### application/
Orquestração dos use cases. Coordena fluxo entre domínio e ports.
Não contém lógica de negócio (fica no domínio) nem detalhes de infraestrutura.
Pode ter @Component para DI, mas nunca importa infrastructure/ ou web/.

### infrastructure/
Adaptadores de saída. Implementam as interfaces definidas no domínio.
Aqui vivem repositórios JPA, publishers Kafka, clientes HTTP externos.
Mapeamento entre objetos de domínio e modelos de persistência acontece aqui.

### web/
Adaptadores de entrada. Controllers REST recebem requisições, convertem
para commands, chamam use cases via port interface, retornam DTOs.

### bootstrap/
Único ponto de configuração Spring. Wiring de dependências.
Sem lógica de negócio.

### test-support/
Implementações in-memory de ports para testes sem infraestrutura real.

### e2e/
Testes Cucumber exercitando o sistema completo via HTTP com Testcontainers.

## Fluxo
HTTP Request → [Controller] → Command → [UseCase] → [Port] → [Adapter] → DB/Kafka

## Decisões de design
- Spring é permitido em application/ para DI — mínimo necessário
- Records Java para Commands, Events e Value Objects
- Domain events emitidos via port após persistência, nunca antes
- Exceções de domínio são RuntimeException — sem checked exceptions no domínio
