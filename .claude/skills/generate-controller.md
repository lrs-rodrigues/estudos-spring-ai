# skill: generate-controller
# Load when: implementing a new REST controller

## Input required before starting
- In-port interface exists in domain/ports/in/
- Use case implemented in application/
- web/MODULE.ctx.md loaded

## Steps
1. Create request DTO in web/dto/
   - Java record with Jakarta Bean Validation annotations
   - Named: {Action}{Entity}Request

2. Create response DTO in web/dto/
   - Java record with static factory: from({DomainObject})
   - Named: {Entity}Response

3. Create controller in web/controller/
   - @RestController + @RequestMapping
   - Injects in-port interface — NOT use case class
   - Maps: request → command → port.execute() → response
   - Named: {Entity}Controller

4. Create controller unit test
   - @WebMvcTest({Entity}Controller.class)
   - Mocks in-port with Mockito
   - Tests: 200/201 happy path, 400 validation, 422/404 domain exceptions
   - Named: {Entity}ControllerTest

5. Add exception mapping to @RestControllerAdvice if new exceptions introduced

## Constraints
- NEVER: controller imports use case class — inject port interface only
- NEVER: domain objects in DTOs
- NEVER: business logic in controller
- ALWAYS: @Valid on request body
- ALWAYS: map domain exceptions to HTTP codes in advice
