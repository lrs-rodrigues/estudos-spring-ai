# skill: generate-use-case
# Load when: implementing a new use case from a feature spec

## Input required before starting
- Feature .ctx.md loaded and present in context
- hexagonal.ctx.md loaded

## Steps (execute in order)
1. Create domain exception(s) in `domain/src/main/java/.../domain/exception/`
   - Extends RuntimeException — no Spring annotations
   - Named: {Condition}Exception

2. Create out-port interface(s) in `domain/src/main/java/.../domain/ports/out/`
   - Pure Java interface, no Spring annotations
   - Methods named after domain operations, not persistence details
   - e.g. save(Order) not persist() or insertIntoDatabase()

3. Create in-port interface in `domain/src/main/java/.../domain/ports/in/`
   - One interface per use case, single method: execute({Command})

4. Create command record in `application/src/main/java/.../application/usecase/`
   - Java record: public record {Action}{Entity}Command(...) {}
   - Only primitives and domain value objects — no JPA entities

5. Create use case class in `application/src/main/java/.../application/usecase/`
   - Implements the in-port interface
   - @Component is acceptable here
   - Constructor injection only — final fields
   - Delegates business logic to domain model

6. Create InMemory fake(s) in `test-support/src/main/java/.../support/fake/`
   - Implements the out-port interface
   - HashMap or ArrayList as backing store
   - Named: InMemory{PortName}

7. Create unit test in `application/src/test/java/...`
   - No Spring — pure Java instantiation
   - Uses InMemory fakes — never Mockito mocks for ports
   - Named: {UseCase}Test
   - One test method per acceptance criterion in .ctx.md

## Constraints
- NEVER: use case importing anything from infrastructure/ or web/
- NEVER: business rules inside command record
- ALWAYS: emit domain events AFTER repository.save()
- ALWAYS: one unit test method per acceptance criterion
