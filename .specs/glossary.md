# Glossary — Ubiquitous Language
# Load ONLY when: creating new domain entities or naming new concepts
# Never load for: refactoring, test generation, adapter implementation

## How to use
Every domain concept in code MUST appear here first.
The name in the glossary is canonical — use verbatim in classes, variables, methods.
If a concept is missing, add it before using it.

## Format
**{ConceptName}** (`{JavaType}`)
{Definition in business language — one paragraph max}
- Synonyms to AVOID: {wrong names}
- Related: {other concepts}

---

## Concepts

<!--
**Order** (`Order.java` — domain entity)
A confirmed intent to purchase one or more products by a Customer.
Transitions: PENDING → CONFIRMED → SHIPPED → DELIVERED | CANCELLED
- Synonyms to AVOID: "purchase", "sale", "transaction"
- Related: OrderItem, Customer, OrderStatus
-->
