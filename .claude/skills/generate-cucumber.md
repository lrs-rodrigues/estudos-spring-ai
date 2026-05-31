# skill: generate-cucumber
# Load when: creating Cucumber E2E scenarios from feature spec

## Input required before starting
- Feature .ctx.md loaded — specifically the Acceptance section
- Full vertical slice implemented (use case + adapter + controller)
- e2e/MODULE.ctx.md loaded

## Steps
1. Create .feature file in e2e/src/test/resources/features/{domain}/
   - Named: {feature}.feature
   - One Feature block per .ctx.md
   - One Scenario per acceptance criterion
   - Use Background for shared setup

2. Write Gherkin — format: Given / When / Then
   - Given: observable system state — not implementation detail
   - When: HTTP call or external event
   - Then: HTTP status + body assertions, or observable state via API

3. Create step definitions in e2e/src/test/java/.../e2e/steps/
   - One class per domain: {Domain}Steps
   - Uses RestAssured for HTTP
   - No direct database access
   - Shared state via instance fields

4. Create CucumberRunner if not exists

## Gherkin Rules
- NEVER: "When I call CreateOrderUseCase" — implementation detail
- NEVER: "Then JpaOrderRepository contains 1 record" — implementation detail
- ALWAYS: "When I submit an order for 2 units of Product A" — behavior
- ALWAYS: scenario names match .ctx.md Acceptance criteria verbatim
