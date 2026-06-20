# Test Plan: [Name]

## ✅ Positive Cases

| Input | Expected Output |
|-------|-----------------|
| valid input | `Ok(result)` |

## 🔄 Boundary Cases

| Input | Expected |
|-------|----------|
| `0` / empty / max | expected behavior |
| `Duration::ZERO` | `Error::InvalidConfig` |

## ❌ Negative Cases

| Input | Expected Error |
|-------|----------------|
| invalid input | `Error::InvalidInput` |
| timeout | `Error::Timeout` |
| cancellation | `Error::Cancelled` |

## 🔍 Mandatory Checks

- [ ] On `Err`, state unchanged (idempotency)
- [ ] No duplicate events/logs
- [ ] No `unwrap()`, `panic!`, blocking in async
- [ ] Validation happens BEFORE backend call
- [ ] Cancellation checked before and during execution

## 🗓️ For `/plan`: Tests as Steps

- [ ] Create test file: `tests/integration/[name].rs`
- [ ] Implement positive test
- [ ] Implement boundary tests
- [ ] Implement negative tests
- [ ] Run `cargo test -- --nocapture`
- [ ] Run `cargo clippy -- -D warnings`