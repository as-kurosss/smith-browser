# Specification: [Module/Function Name]

## 🎯 Purpose
[1 sentence: why it's needed, what problem it solves]

## 📥 Input

| Parameter | Type | Constraint | Example |
|-----------|------|------------|---------|
| `param` | `Type` | constraint | `example` |

## 📤 Output

| Result | Type | Side Effect | Example |
|--------|------|-------------|---------|
| `result` | `Type` | effect | `example` |

**On error:** error type | what DOES NOT change

## ⚠️ Boundaries

- What if input is empty / `0` / `NaN` / max?
- What if called in an invalid state?
- What if timeout occurs?
- What if operation is cancelled?

## ✅ Success Criteria

- [ ] All scenarios from "Boundaries" handled without panics
- [ ] State doesn't break on error (idempotency)
- [ ] Log/metric records result or failure cause
- [ ] No `unwrap()`, `panic!`, `expect()` in implementation

## 🗓️ Implementation Plan (for `/plan`)

- [ ] Create/update file: `src/[module]/[file].rs`
- [ ] Implement types and functions with contracts
- [ ] Add tests: positive, boundary, negative
- [ ] Update docs: `ARCHITECTURE.md` or `docs/adr/`
- [ ] Checks: `cargo test`, `cargo clippy -- -D warnings`