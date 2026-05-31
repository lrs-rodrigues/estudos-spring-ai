---
ctx-version: 1.0
type: contract
scope: {api-name}
updated: YYYY-MM-DD
load-when: implementing controllers or clients for {api-name}
tokens: ~NNN
---

# Contract: {API Name}

## Type
{REST | AsyncAPI | gRPC}

## Base Path
{/api/v1/{resource}}

## Endpoints
- POST   /{resource}      → 201 {ResourceId}        — {description}
- GET    /{resource}/{id} → 200 {ResourceResponse}   — {description}
- DELETE /{resource}/{id} → 204                      — {description}

## Key Rules
- Authentication: {Bearer JWT | API Key | none}
- Error format: RFC 7807 Problem Details
- Date/time: ISO 8601

## Error Codes (domain exception → HTTP status)
- {ConditionException} → 422 UNPROCESSABLE_ENTITY
- {NotFoundException}  → 404 NOT_FOUND
- {ConflictException}  → 409 CONFLICT

## Constraints
- NEVER: expose database auto-increment IDs
- NEVER: return stack traces in error responses
- ALWAYS: validate input before calling use case
