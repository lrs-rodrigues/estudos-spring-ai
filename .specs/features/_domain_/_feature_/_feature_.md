# Feature: {Feature Name}

## Contexto
{Por que essa feature existe. Qual problema de negócio resolve.
Quem é o usuário e qual é o objetivo. 2-4 parágrafos.}

## Regras de Negócio
{Liste como verdades absolutas do domínio — não como implementação.}

1. {Regra 1 — presente: "Um pedido só pode ser criado se..."}
2. {Regra 2}
3. {Regra 3}

## Fluxo Principal
1. {Ator} {ação}
2. Sistema {verificação}
3. Sistema {resultado}

## Fluxos Alternativos
### {Condição de erro 1}
- Quando: {trigger}
- Resultado: {comportamento}

## Critérios de Aceite
{Copiar diretamente para .ctx.md Acceptance e para .feature Cucumber}

- Dado {contexto positivo} → {resultado esperado}
- Dado {contexto negativo 1} → {exceção ou erro}
- Dado {contexto negativo 2} → {exceção ou erro}
- Dado {edge case} → {comportamento esperado}

## Decisões de Design
- **Decisão**: {o que foi decidido}
  **Motivo**: {por quê — alternativas descartadas}

## Histórico
- {YYYY-MM-DD}: criação
