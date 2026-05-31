---
ctx-version: 1.0
type: architecture
scope: global
updated: YYYY-MM-DD
load-when: creating new modules, adding dependencies, checking build structure
tokens: ~60
---

# Module Structure

## Maven Modules
- domain: entities, value objects, ports in/out, exceptions, events
- application: use cases, commands — depends on domain only
- infrastructure: JPA, Kafka, HTTP adapters — depends on domain only
- web: REST controllers, DTOs — depends on application + domain
- bootstrap: Spring Boot entry point, wiring — depends on all
- test-support: InMemory fakes, fixtures — test scope only
- e2e: Cucumber tests — test scope, depends on bootstrap

## Key Paths
- exceptions:    domain/src/main/java/.../domain/exception/
- ports in:      domain/src/main/java/.../domain/ports/in/
- ports out:     domain/src/main/java/.../domain/ports/out/
- use cases:     application/src/main/java/.../application/usecase/
- JPA adapters:  infrastructure/src/main/java/.../infrastructure/persistence/
- Kafka:         infrastructure/src/main/java/.../infrastructure/messaging/
- HTTP clients:  infrastructure/src/main/java/.../infrastructure/http/
- controllers:   web/src/main/java/.../web/controller/
- DTOs:          web/src/main/java/.../web/dto/
- fakes:         test-support/src/main/java/.../support/fake/
- fixtures:      test-support/src/main/java/.../support/fixture/
- features:      e2e/src/test/resources/features/
- steps:         e2e/src/test/java/.../e2e/steps/

## Constraints
- NEVER: dependency from domain to any other internal module
- NEVER: dependency from application to infrastructure or web
- ALWAYS: test-support is provided/test scope — never production
