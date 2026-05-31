---
ctx-version: 1.0
type: architecture
scope: global
updated: YYYY-MM-DD
load-when: generating any new class, use case, adapter, port, or controller
tokens: ~80
---

# Hexagonal Architecture

## Rules
- domain/ has zero knowledge of infrastructure, web, bootstrap, or Spring
- application/ has zero knowledge of infrastructure/ or web/
- ports are interfaces defined in domain/ports/ — never concrete classes
- adapters implement ports and live in infrastructure/ (out) or web/ (in)
- use cases live in application/, constructor injection only
- web/ controllers inject in-port interfaces, never use case class directly
- test-support/ is test scope only — never production dependency

## Structure
[web] ──(in-ports)──► [application] ──(out-ports)──► [infrastructure]
                            │
                         [domain]
                    (entities, ports, exceptions)

## Module Dependency Rules
- domain      → no internal dependencies
- application → domain only
- infrastructure → domain only
- web         → application + domain
- bootstrap   → all (wiring only)
- test-support → domain + application (test scope)
- e2e         → bootstrap (full stack, test scope)

## Constraints
- NEVER: @Entity, @Repository, @Service, @Component inside domain/
- NEVER: use case importing JPA, Kafka, or any infrastructure class
- NEVER: controller importing use case class — inject port interface
- NEVER: adapter containing business logic
- ALWAYS: create port interface before adapter
- ALWAYS: one adapter per port interface
- ALWAYS: map at adapter boundary — domain objects stay pure
