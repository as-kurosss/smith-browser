# ADR-001: Lib-First Architecture

**Date:** 2026-06-19  
**Status:** Accepted

## Context

We need to structure the project for:
- Testability
- Reusability (CLI, HTTP API, gRPC, etc.)
- Clear separation of concerns
- AI agent collaboration

## Decision

Adopt **lib-first architecture** with three crates:

1. **`{{project_name}}-core`** — Pure business logic, types, traits
   - No external dependencies (except std + basic libs)
   - No I/O, no network, no filesystem
   - Fully testable in isolation

2. **`{{project_name}}-runtime`** — Backends, integrations
   - Database clients, HTTP clients, browser automation
   - Implements traits from `core`
   - Isolates external dependencies

3. **`{{project_name}}-cli`** — Binary entrypoint
   - Thin wrapper over `runtime`
   - Argument parsing, logging setup
   - No business logic

**Dependency flow:** `cli → runtime → core`

## Consequences

### Positive
- ✅ Core is fully testable without mocks
- ✅ Easy to add new transports (HTTP, gRPC) — just new crate
- ✅ Clear boundaries for AI agents
- ✅ Reusable core in different contexts

### Negative
- ❌ More boilerplate (3 crates instead of 1)
- ❌ Need to define traits in core, implement in runtime
- ❌ Slightly more complex workspace setup

## Related Decisions

- ADR-002: Contracts First Development
- ADR-003: Error Handling Strategy