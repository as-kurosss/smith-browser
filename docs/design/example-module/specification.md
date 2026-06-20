# Specification: ExampleModule | rust-agent-template

## 🎯 Purpose
Demonstrate the documentation structure for a new module. This is a placeholder example showing how to write specification, contract, test-plan, and brief for any feature.

## 📥 Input

| Parameter | Type | Constraint | Example |
|-----------|------|------------|---------|
| `config` | `ExampleConfig` | Must be valid (see contract) | `ExampleConfig { timeout: Duration::from_secs(5) }` |

## 📤 Output

| Result | Type | Side Effect | Example |
|--------|------|-------------|---------|
| `result` | `Result<(), ExampleError>` | None (pure function) | `Ok(())` or `Err(ExampleError::InvalidConfig)` |

**On error:** `ExampleError` | State does NOT change

## ⚠️ Boundaries

- What if `config.timeout = Duration::ZERO`? → `ExampleError::InvalidConfig`
- What if `config.timeout > 1 hour`? → `ExampleError::InvalidConfig`
- What if operation is cancelled? → `ExampleError::Cancelled`
- What if timeout occurs? → `ExampleError::Timeout`

## ✅ Success Criteria

- [ ] All scenarios from "Boundaries" handled without panics
- [ ] State doesn't break on error (idempotency)
- [ ] Log/metric records result or failure cause
- [ ] No `unwrap()`, `panic!`, `expect()` in implementation
- [ ] Validation happens BEFORE backend call

## 🗓️ Implementation Plan (for `/plan`)

- [ ] Create file: `src/core/example.rs`
- [ ] Implement types: `ExampleConfig`, `ExampleError`
- [ ] Implement function: `validate_example_config()`
- [ ] Add tests: positive, boundary, negative
- [ ] Update docs: `ARCHITECTURE.md`
- [ ] Checks: `cargo test`, `cargo clippy -- -D warnings`