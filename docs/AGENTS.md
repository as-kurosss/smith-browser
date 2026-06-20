# AI Agents Guide

## 🌐 Language Policy

- 📄 **Documentation, Contracts, Tests, Code Comments:** STRICTLY ENGLISH
- 💬 **Communication with Human Owner:** Follow owner's language preference
- 🤖 **AI Prompts & Instructions:** ENGLISH only (do not translate technical terms)

## 🏗️ Architecture Principles

### 1. Lib-First
- All business logic in `crates/{{project_name}}-core/src/lib.rs`
- CLI (`crates/{{project_name}}-cli`) is a thin wrapper
- Core knows NOTHING about CLI, HTTP, gRPC, or other transports

### 2. Workspace Structure
- Each crate has clear responsibility
- Dependencies flow DOWN only: `cli → runtime → core`
- Core never depends on runtime or cli

### 3. Read Project Context
**BEFORE starting any task, agents MUST read:**
- `docs/ARCHITECTURE.md` — project architecture and technology stack
- `docs/adr/` — architectural decisions
- `Cargo.toml` — actual dependencies

**The `ARCHITECTURE.md` file defines which technologies to use for this specific project.**

## 📋 Documentation Requirements

Every module MUST have:
- `specification.md` — input/output, boundaries, success criteria
- `contract.md` — requirements, guarantees, prohibitions, failures
- `test-plan.md` — test scenarios, mandatory checks
- `brief.md` — instructions for coding agent

Use templates from `docs/templates/`.

## 🦀 Rust Idioms

See `docs/RUST_IDIOMS.md` for detailed rules.

**Key rules:**
- No `unwrap()`, `expect()`, `panic!` in library code
- Use `thiserror` for library errors, `anyhow` for application
- Use `Result<T, E>` everywhere
- Prefer `&str` over `String` in function arguments
- Use `Arc<T>` for shared state
- Use `tokio` for async runtime

## 🔐 Dependency Policy

**BEFORE running `cargo add <crate>`:**
1. Check license on crates.io
2. Verify it's in allowed list (see `docs/LICENSE_POLICY.md`)
3. If copyleft (LGPL, GPL, AGPL) → STOP and ask owner
4. Update `THIRD_PARTY_NOTICES.md`
5. Run `cargo deny check licenses && cargo audit`

**Use `smith-security` agent for license validation.**

## 🧪 Testing Strategy

- **Unit tests:** inside `src/` in `#[cfg(test)] mod tests`
- **Integration tests:** in `tests/integration/`
- **Mock backends:** for isolating external dependencies
- **Coverage:** positive, negative, boundaries, cancellation, timeout

## 📝 Code Quality

- `cargo fmt` before commit
- `cargo clippy -- -D warnings` — zero warnings
- `cargo deny check licenses` — license compliance
- `cargo audit` — security vulnerabilities

## 🔄 Workflow

1. **Architect** creates docs (spec → contract → test-plan → brief)
2. **Planner** creates `/plan` from docs
3. **Coder** implements code + tests + mentorship explanation
4. **Debugger** fixes failing tests
5. **Compliance** verifies consistency
6. **Security** validates licenses

## 🎓 Mentorship

**Coder agent MUST provide after code:**
- **Why this approach?** — idiomatic Rust reasoning
- **How it works?** — explain complex parts for beginners
- **Trade-offs** — pros/cons
- **Test explanations** — why these tests, what edge cases

## 📚 Resources

- Templates: `docs/templates/`
- ADR: `docs/adr/`
- Agent prompts: `agents/prompts/`