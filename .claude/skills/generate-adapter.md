# skill: generate-adapter
# Load when: implementing a new infrastructure adapter (JPA, Kafka, HTTP)

## Input required before starting
- Out-port interface exists in domain/ports/out/
- InMemory fake exists in test-support/
- infrastructure/MODULE.ctx.md loaded

## Steps for JPA Adapter
1. Create JPA entity in infrastructure/persistence/
   - Annotated with @Entity, @Table — named: {Entity}JpaEntity
   - Has static toDomain() and fromDomain() mapping methods

2. Create Spring Data interface (infrastructure-internal only)
   - Extends JpaRepository<{Entity}JpaEntity, {IdType}>
   - Named: Spring{Entity}Repository

3. Create adapter class implementing the domain port
   - Named: Jpa{Entity}Repository — implements domain out-port
   - Constructor injects Spring Data repository
   - Maps domain ↔ JPA at this boundary only

4. Create integration test
   - @DataJpaTest or @SpringBootTest + Testcontainers
   - Tests adapter in isolation — no use cases
   - Named: Jpa{Entity}RepositoryIT

## Steps for Kafka Adapter
1. Create class in infrastructure/messaging/
2. Implements domain EventPublisher port
3. Maps domain events to Kafka messages at boundary
4. Integration test uses @EmbeddedKafka or Testcontainers Kafka

## Steps for HTTP Client Adapter
1. Create class in infrastructure/http/
2. Implements domain external-service port
3. Uses RestClient — configured via constructor injection
4. Integration test uses WireMock

## Constraints
- NEVER: business logic inside adapters
- NEVER: domain objects with JPA annotations
- ALWAYS: one adapter per port interface
- ALWAYS: mapping only at adapter boundary
