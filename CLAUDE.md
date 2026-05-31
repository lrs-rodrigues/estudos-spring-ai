# CLAUDE.md
# Agent instruction file — read this first, every session

## Project
Java 25 · Maven multi-module · Hexagonal Architecture · Spring Boot 4

## Commands
```bash
# Build
mvn clean install -DskipTests

# Unit tests only (fast, no infrastructure)
mvn test -pl domain,application,test-support

# Integration tests (Testcontainers — requires Docker)
mvn verify -pl infrastructure,web

# E2E / Cucumber
mvn verify -pl e2e

# All tests
mvn verify

# Architecture rules (ArchUnit)
mvn test -pl domain -Dtest="*ArchTest"

# Lint / static analysis
mvn checkstyle:check spotbugs:check
```

## Modules
| Module         | Responsibility                                      |
|----------------|-----------------------------------------------------|
| domain         | Entities, value objects, ports (interfaces), exceptions |
| application    | Use cases — orchestration only, no Spring           |
| infrastructure | Adapters out: JPA, Kafka, HTTP clients              |
| web            | Adapters in: REST controllers, DTOs                 |
| bootstrap      | @SpringBootApplication, DI wiring, config           |
| test-support   | InMemory fakes, fixtures, shared test utilities     |
| e2e            | Cucumber feature files + step definitions           |

## Context Loading Strategy
Always load first:
- `.claude/ctx-index.md`
- `.claude/context/current-sprint.ctx.md`

Load based on task type:
- **new feature**      → `.specs/features/{domain}/{feature}.ctx.md` + `.specs/architecture/hexagonal.ctx.md`
- **new use case**     → `.specs/features/{domain}/{feature}.ctx.md` + `.claude/skills/generate-use-case.md`
- **new adapter**      → `infrastructure/MODULE.ctx.md` + `.claude/skills/generate-adapter.md`
- **new controller**   → `web/MODULE.ctx.md` + `.claude/skills/generate-controller.md`
- **cucumber scenario**→ `.specs/features/{domain}/{feature}.ctx.md` + `.claude/skills/generate-cucumber.md`
- **new concept/name** → `.specs/glossary.md` (only this case)
- **arch violation**   → `.specs/architecture/hexagonal.ctx.md` + sensor output

Never load:
- Human `.md` files when `.ctx.md` counterpart exists
- Raw Gradle/Maven test logs — use sensor output instead
- Multiple feature `.ctx.md` files in the same session
- `glossary.md` unless creating or renaming domain concepts

## Architecture Rules (enforced by ArchUnit — see DomainArchTest)
- `domain/` NEVER imports `infrastructure/`, `web/`, `bootstrap/`, or Spring
- `application/` NEVER imports `infrastructure/` or `web/`
- Ports are interfaces defined in `domain/ports/`
- Adapters implement ports and live in `infrastructure/`
- Use cases live in `application/`, use constructor injection only
- `web/` calls use cases only — never domain services or repositories directly

## Naming Conventions
- Use case:       `{Action}{Entity}UseCase`         e.g. `CreateOrderUseCase`
- Port in:        `{Entity}Port` in domain/ports/in  e.g. `OrderPort`
- Port out:       `{Entity}Repository`, `{Entity}Publisher` in domain/ports/out
- Adapter:        `{Tech}{Entity}{Role}`             e.g. `JpaOrderRepository`
- Fake (test):    `InMemory{Port}`                   e.g. `InMemoryOrderRepository`
- Command:        `{Action}{Entity}Command`          e.g. `CreateOrderCommand`
- Event:          `{Entity}{Action}Event`            e.g. `OrderCreatedEvent`
- Exception:      `{Condition}Exception`             e.g. `InsufficientCreditException`

## What NEVER to do
- Generate `@Entity`, `@Repository`, `@Component`, `@Service` inside `domain/`
- Skip port interface and go directly to adapter implementation
- Put business logic inside adapters or controllers
- Use `Optional.get()` without `isPresent()` or `orElseThrow()`
- Create use cases that import JPA, Kafka, or HTTP classes
- Emit domain events before persisting the aggregate
- Use `@Autowired` field injection — constructor injection only
- Run E2E tests to validate domain logic — use unit tests for that

## Session Rules
- One feature scope per session — do not mix features
- After completing a unit of work, update the corresponding `.ctx.md`
- If ArchUnit tests fail, fix architecture violation before generating new code
- Always run the arch sensor before starting a new implementation task
