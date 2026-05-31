# PLAYBOOK — Java Hexagonal + AI Agent Context Convention
# Versão 1.0 — use em qualquer projeto Java 25 + Maven + Hexagonal

---

## O que é este playbook

Um guia operacional para estruturar projetos Java de forma que agentes de IA
(Claude, Cursor, Aider, GitHub Copilot) possam operar com contexto mínimo,
decisões corretas e rastreabilidade completa entre specs, código e testes.

A convenção tem três pilares:
1. **Separação de contexto por público** — documentação humana vs. `.ctx.md` para agentes
2. **Carregamento sob demanda** — o agente só lê o que precisa para a tarefa atual
3. **Sensores como feedback loop** — testes e validações produzem output compacto e legível

---

## Estrutura de arquivos

```
project-root/
│
├── CLAUDE.md                          # comportamento do agente, comandos, regras
├── AGENT.md                           # instruções de workflow do agente
├── pom.xml                            # Maven root — todos os módulos declarados
│
├── .claude/
│   ├── ctx-index.md                   # índice de todos os .ctx.md (auto-gerado)
│   ├── context/
│   │   ├── current-sprint.ctx.md      # escopo ativo do sprint
│   │   └── known-issues.ctx.md        # problemas que o agente deve evitar
│   ├── skills/
│   │   ├── generate-use-case.md       # receita: como gerar um use case
│   │   ├── generate-adapter.md        # receita: como gerar um adapter
│   │   ├── generate-controller.md     # receita: como gerar um controller
│   │   ├── generate-cucumber.md       # receita: como gerar cenários Cucumber
│   │   └── generate-ctx.md            # receita: como criar um .ctx.md
│   └── sensors/
│       ├── arch-sensor.sh             # roda ArchUnit, retorna só violações
│       ├── test-sensor.sh             # roda testes, retorna só falhas
│       ├── drift-sensor.sh            # detecta specs sem .ctx.md e vice-versa
│       ├── ctx-validate.sh            # valida frontmatter de todos os .ctx.md
│       └── ctx-index.sh               # regenera ctx-index.md
│
├── .specs/
│   ├── architecture/
│   │   ├── hexagonal.md               # arquitetura hexagonal — versão humana
│   │   ├── hexagonal.ctx.md           # arquitetura hexagonal — versão agente
│   │   ├── module-structure.md        # módulos Maven — versão humana
│   │   └── module-structure.ctx.md    # módulos Maven — versão agente
│   ├── features/
│   │   └── {domain}/
│   │       └── {feature}/
│   │           ├── {feature}.md       # spec da feature — versão humana
│   │           └── {feature}.ctx.md   # spec da feature — versão agente
│   ├── contracts/
│   │   └── {api}.ctx.md              # resumo de contrato para o agente
│   └── glossary.md                   # ubiquitous language — carregado sob demanda
│
├── domain/
│   ├── MODULE.ctx.md
│   └── pom.xml
├── application/
│   ├── MODULE.ctx.md
│   └── pom.xml
├── infrastructure/
│   ├── MODULE.ctx.md
│   └── pom.xml
├── web/
│   ├── MODULE.ctx.md
│   └── pom.xml
├── test-support/
│   ├── MODULE.ctx.md
│   └── pom.xml
├── bootstrap/
│   └── pom.xml
└── e2e/
    ├── MODULE.ctx.md
    └── pom.xml
```

---

## Schema do arquivo `.ctx.md`

Todo `.ctx.md` começa com frontmatter YAML obrigatório:

```yaml
---
ctx-version: 1.0
type: [architecture | feature | contract | module | sprint | issues]
scope: [domain name, module name, or "global"]
updated: YYYY-MM-DD
load-when: [trigger específico — quando o agente deve carregar este arquivo]
do-not-load-when: [opcional — quando explicitamente NÃO carregar]
tokens: ~N   # estimativa: contar palavras × 1.3
---
```

**Regras de qualidade:**
- Máximo 150 linhas por arquivo — dividir se maior
- Linguagem imperativa: "emit event", não "você deve emitir"
- Sem "geralmente", "talvez", "pode ser" — seja absoluto
- Cada linha é um fato ou regra verificável
- Após criar: adicionar entrada no `ctx-index.md`
- Rodar `ctx-validate.sh` antes de commitar

---

## Convenção de duas versões

| Arquivo             | Público      | Conteúdo                                      |
|---------------------|--------------|-----------------------------------------------|
| `feature.md`        | Humanos      | Contexto, histórico, decisões, justificativas |
| `feature.ctx.md`    | Agente       | Regras, estrutura, ports, acceptance criteria |
| `hexagonal.md`      | Humanos      | Explicação das camadas, fluxo, motivações     |
| `hexagonal.ctx.md`  | Agente       | Regras, constraints, diagrama ASCII           |

O agente **nunca** carrega o `.md` humano quando existe um `.ctx.md` correspondente.

---

## Workflow por tipo de tarefa

### Implementar um nova feature (vertical slice completo)

```
1. Criar .specs/features/{domain}/{feature}/{feature}.md     (humano escreve)
2. Criar .specs/features/{domain}/{feature}/{feature}.ctx.md (humano ou agente)
3. Adicionar entrada no .claude/ctx-index.md
4. Rodar: bash .claude/sensors/arch-sensor.sh                (verificar baseline)
5. Agente carrega: {feature}.ctx.md + hexagonal.ctx.md + generate-use-case.md
6. Agente gera: exceptions → ports → use case → unit tests
7. Agente carrega: {feature}.ctx.md + infrastructure/MODULE.ctx.md + generate-adapter.md
8. Agente gera: JPA entity → adapter → integration test
9. Agente carrega: {feature}.ctx.md + web/MODULE.ctx.md + generate-controller.md
10. Agente gera: DTOs → controller → controller test
11. Agente carrega: {feature}.ctx.md + e2e/MODULE.ctx.md + generate-cucumber.md
12. Agente gera: .feature file → step definitions
13. Rodar: bash .claude/sensors/test-sensor.sh all
14. Atualizar {feature}.ctx.md com implemented-in e tested-by
15. Rodar: bash .claude/sensors/drift-sensor.sh               (verificar coerência)
```

### Corrigir violação arquitetural

```
1. Rodar: bash .claude/sensors/arch-sensor.sh
2. Agente carrega: output do sensor + hexagonal.ctx.md
3. Agente identifica: qual import violou qual regra
4. Agente corrige: move classe ou introduz port interface
5. NUNCA: suprimir regra ArchUnit — corrigir a causa raiz
```

### Criar novo .ctx.md

```
1. Agente carrega: .claude/skills/generate-ctx.md
2. Agente gera: arquivo com frontmatter + seções corretas para o type
3. Rodar: bash .claude/sensors/ctx-validate.sh
4. Adicionar entrada no .claude/ctx-index.md
```

### Início de sprint

```
1. Atualizar: .claude/context/current-sprint.ctx.md
2. Rodar: bash .claude/sensors/drift-sensor.sh    (checar pendências do sprint anterior)
3. Rodar: bash .claude/sensors/ctx-index.sh       (regenerar índice)
4. Rodar: bash .claude/sensors/arch-sensor.sh     (baseline limpo)
```

---

## Estratégia de carregamento de contexto

O agente deve carregar contexto proporcional ao escopo da tarefa.
**Nunca jogar o projeto inteiro no contexto.**

| Tarefa                  | Arquivos a carregar                                              |
|-------------------------|------------------------------------------------------------------|
| Qualquer tarefa         | `ctx-index.md` + `current-sprint.ctx.md`                       |
| Nova feature            | `{feature}.ctx.md` + `hexagonal.ctx.md`                        |
| Novo use case           | `{feature}.ctx.md` + `generate-use-case.md`                    |
| Novo adapter            | `{module}/MODULE.ctx.md` + `generate-adapter.md`               |
| Novo controller         | `{feature}.ctx.md` + `web/MODULE.ctx.md` + `generate-controller.md` |
| Cucumber                | `{feature}.ctx.md` + `e2e/MODULE.ctx.md` + `generate-cucumber.md` |
| Novo conceito de domínio| `glossary.md` (único caso de carregar o `.md` humano)           |
| Violação arquitetural   | `hexagonal.ctx.md` + output do arch-sensor                      |

**Regras de sessão:**
- Uma feature por sessão — não misturar escopos
- Ao terminar uma unidade de trabalho, atualizar `.ctx.md` correspondente
- Resetar sessão em vez de acumular contexto indefinidamente

---

## Convenções de nomenclatura

| Conceito          | Padrão                          | Exemplo                    |
|-------------------|---------------------------------|----------------------------|
| Use case          | `{Action}{Entity}UseCase`       | `CreateOrderUseCase`       |
| Port in           | `{Entity}Port` (em domain/ports/in) | `OrderPort`            |
| Port out          | `{Entity}Repository`            | `OrderRepository`          |
| Port out (events) | `{Entity}Publisher`             | `OrderEventPublisher`      |
| Adapter JPA       | `Jpa{Entity}Repository`         | `JpaOrderRepository`       |
| JPA entity        | `{Entity}JpaEntity`             | `OrderJpaEntity`           |
| Fake (test)       | `InMemory{PortName}`            | `InMemoryOrderRepository`  |
| Command           | `{Action}{Entity}Command`       | `CreateOrderCommand`       |
| Event             | `{Entity}{Action}Event`         | `OrderCreatedEvent`        |
| Exception         | `{Condition}Exception`          | `InsufficientCreditException` |
| Controller        | `{Entity}Controller`            | `OrderController`          |
| Request DTO       | `{Action}{Entity}Request`       | `CreateOrderRequest`       |
| Response DTO      | `{Entity}Response`              | `OrderResponse`            |
| Step definitions  | `{Domain}Steps`                 | `OrderSteps`               |

---

## Harness de testes — três camadas

### Unitário (domain + application)
- Sem Spring, sem banco, sem rede
- InMemory fakes do `test-support`
- Rápidos, determinísticos, milissegundos
- Cobre: todas as regras de domínio + cada acceptance criterion do `.ctx.md`

### Integração (infrastructure + web)
- Testcontainers para infraestrutura real (PostgreSQL, Kafka)
- Testa o adapter em isolamento — sem use cases
- `@DataJpaTest` para repositórios JPA
- `@WebMvcTest` para controllers

### E2E — Cucumber (e2e)
- Sistema completo via HTTP
- Testcontainers para banco e broker
- Cenários derivados diretamente dos acceptance criteria do `.ctx.md`
- Step definitions usam RestAssured — zero acesso direto a banco

---

## ArchUnit — regras como código

O `DomainArchTest` no módulo `domain` é o sensor arquitetural primário.
Codifica as mesmas regras do `hexagonal.ctx.md` — são a fonte da verdade.

```java
@ArchTest
static final ArchRule domain_is_framework_free =
    noClasses().that().resideInAPackage("..domain..")
        .should().dependOnClassesThat()
        .resideInAnyPackage(
            "org.springframework..",
            "jakarta.persistence..",
            "org.apache.kafka.."
        );

@ArchTest
static final ArchRule application_knows_no_infrastructure =
    noClasses().that().resideInAPackage("..application..")
        .should().dependOnClassesThat()
        .resideInAnyPackage("..infrastructure..", "..web..");
```

Quando o agente gera código errado, esse teste quebra.
O output do teste é o feedback — compacto, acionável, sem leitura de logs.

---

## Manutenção da coerência ao longo do tempo

**Specs como fonte de verdade, código como derivado.**
Quando uma regra de negócio muda: spec muda primeiro, código depois.

**Versionamento junto:**
`.ctx.md` e implementação vivem no mesmo commit. Drift é um bug.

**Glossário como âncora:**
Nenhum conceito de domínio é inventado fora do `glossary.md`.

**Índice sempre atualizado:**
Após criar qualquer `.ctx.md`, rodar `ctx-index.sh` e commitar o índice.

**Sensores no CI:**
Adicionar ao pipeline de CI:
```yaml
- name: Validate CTX files
  run: bash .claude/sensors/ctx-validate.sh

- name: Check architecture
  run: mvn test -pl domain -Dtest="*ArchTest"

- name: Check spec drift
  run: bash .claude/sensors/drift-sensor.sh
```

---

## Adicionando uma nova feature ao projeto — checklist

- [ ] Conceitos de domínio adicionados ao `glossary.md`
- [ ] `{feature}.md` criado em `.specs/features/{domain}/{feature}/`
- [ ] `{feature}.ctx.md` criado com frontmatter válido
- [ ] Entrada adicionada ao `.claude/ctx-index.md`
- [ ] `ctx-validate.sh` passou sem erros
- [ ] `arch-sensor.sh` limpo antes de começar
- [ ] Use case gerado com port + fake + unit test
- [ ] Adapter gerado com integration test (Testcontainers)
- [ ] Controller gerado com unit test (@WebMvcTest)
- [ ] Cucumber `.feature` gerado com step definitions
- [ ] `test-sensor.sh all` passou
- [ ] `drift-sensor.sh` limpo
- [ ] `{feature}.ctx.md` atualizado com `implemented-in` e `tested-by`
- [ ] Sprint atualizado em `current-sprint.ctx.md`

---

## Referências de leitura

- Hexagonal Architecture (Alistair Cockburn): `alistair.cockburn.us/hexagonal-architecture`
- ArchUnit: `archunit.org`
- Testcontainers: `testcontainers.com`
- Cucumber: `cucumber.io`
- Context Engineering (Simon Willison): `simonwillison.net`
