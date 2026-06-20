# Brief: ExampleModule | rust-agent-template

## 📁 Sources (read in priority order)

1. `docs/design/example-module/specification.md` — input/output, boundaries
2. `docs/design/example-module/contract.md` — requirements, guarantees
3. `docs/design/example-module/test-plan.md` — test scenarios
4. `docs/ARCHITECTURE.md` — project architecture
5. `docs/AGENTS.md` — rules, stack

## 🔗 Cross-references

- `docs/design/example-module/brief.md` — current document
- `docs/adr/001-lib-first-architecture.md` — architecture decision

## 🎯 Task

Implement `ExampleModule` following the specification, contract, and test-plan. Create types, validation function, and comprehensive tests.

## 📋 Output Format (strict)

```text
[File] → [Entities] → [cfg-flags] → [Tests] → [Validation]
```

## ✅ Mandatory Elements

- `validate_example_config()` in `src/core/example.rs` (validation BEFORE backend)
- Unified `ExampleError` (`thiserror`) with exact names from contract
- Signature with `ExampleConfig { timeout: Duration, cancellation: CancellationToken }`
- Tests: `#[cfg(test)] mod tests` + `tests/integration/`
- Mock backend with `Arc<Mutex<MockState>>` for idempotency check

## 🚫 Prohibitions

- ❌ Don't generate code at plan stage
- ❌ Don't use `unwrap()`/`panic!`/`expect()`
- ❌ Don't change contract without approval
- ❌ Don't create separate test files (use `mod tests`)

## 🔄 Process

1. Create `src/core/example.rs` with types and validation
2. Add unit tests in `mod tests`
3. Add integration tests in `tests/integration/example_tests.rs`
4. Run `cargo test && cargo clippy -- -D warnings`

## 📝 Metadata

- **Author:** rust-agent-template Architect
- **Date:** 2026-06-20
- **Status:** `[approved]`