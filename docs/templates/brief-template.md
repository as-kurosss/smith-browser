# Brief: [Module Name]

## 📁 Sources (read in priority order)

1. `docs/design/[module]/specification.md` — input/output, boundaries
2. `docs/design/[module]/contract.md` — requirements, guarantees
3. `docs/design/[module]/test-plan.md` — test scenarios
4. `docs/adr/XXX-[module].md` — architectural decisions
5. `docs/ARCHITECTURE.md`, `docs/AGENTS.md` — rules, stack

## 🔗 Cross-references

- `docs/design/[module]/brief.md` — current document
- `docs/adr/XXX-[module].md` — related decisions

## 🎯 Task

[Describe task: implement module, generate code, etc.]

## 📋 Output Format (strict)

```text
[File] → [Entities] → [cfg-flags] → [Tests] → [Validation]
```

## ✅ Mandatory Elements

- `validate_*()` in `src/core/[module].rs` (validation BEFORE backend)
- Unified `[Module]Error` (`thiserror`) with exact names from contract
- Signature with `[Module]Config { timeout: Duration, cancellation: CancellationToken }`
- Tests: `#[cfg(test)] mod tests` + `tests/integration/`
- Mock backend with `Arc<Mutex<MockState>>` for idempotency check

## 🚫 Prohibitions

- ❌ Don't generate code at plan stage
- ❌ Don't use `unwrap()`/`panic!`/`expect()`
- ❌ Don't change contract without approval
- ❌ Don't create separate test files (use `mod tests`)

## 🔄 Process

1. [First step]
2. [Second step]
3. [Third step]

## 📝 Metadata

- **Author:** [Agent role]
- **Date:** [YYYY-MM-DD]
- **Status:** `[draft]` / `[approved]` / `[deprecated]`