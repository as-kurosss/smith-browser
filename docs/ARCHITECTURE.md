# Architecture

## Overview

This project follows **lib-first architecture** with strict separation of concerns.

## Workspace Structure

```text
crates/
├── {{project_name}}-core/       # Pure business logic, types, traits
├── {{project_name}}-runtime/    # Backends, integrations, external deps
└── {{project_name}}-cli/        # Binary entrypoint (thin wrapper)
```

## Dependency Flow

```text
cli → runtime → core
```

**Rules:**
- `core` depends on NOTHING internal (only std + external libs)
- `runtime` depends on `core`
- `cli` depends on `runtime` and `core`

## Technology Stack

> **IMPORTANT:** This section MUST be filled by the project owner or agent during initialization.
> Agents MUST read this file to understand which technologies to use.

### Core Stack
- **Language:** Rust 1.95.0
- **Async runtime:** `tokio`
- **Error handling:** `thiserror` (library), `anyhow` (application)
- **Serialization:** `serde`, `serde_json`
- **Logging:** `tracing`

### Project-Specific Technologies

<!-- PROJECT_OWNER: Fill this section with your project's specific technologies -->
<!-- Example:
- Browser automation: `playwright-rust`
- Database: `sqlx` with PostgreSQL
- HTTP client: `reqwest`
-->

**TODO:** Define project-specific technologies here.

## Core Principles

### 1. Lib-First
All business logic lives in `{{project_name}}-core`. The CLI is a thin wrapper.

### 2. Contracts First
Every module has:
- `specification.md` — WHAT we build
- `contract.md` — GUARANTEES we provide
- `test-plan.md` — HOW we test
- `brief.md` — instructions for AI agents

### 3. Error Handling
- Use `thiserror` for library errors
- Use `anyhow` for application errors
- **NEVER** use `unwrap()`, `expect()`, or `panic!` in library code
- Return `Result<T, E>` everywhere

### 4. Async Patterns
- Use `tokio` as async runtime
- Use `tokio::task::spawn_blocking` for blocking operations
- Use `CancellationToken` for cancellation

### 5. Testing
- Unit tests: `#[cfg(test)] mod tests` inside `src/`
- Integration tests: `tests/integration/`
- Mock backends for isolation

## Documentation-Driven Development

Every new module follows this workflow:
1. `specification.md` → approved
2. `contract.md` → approved
3. `test-plan.md` → approved
4. `brief.md` → approved
5. `/plan` → approved
6. Code implementation
7. Tests
8. ADR (if architectural decision)