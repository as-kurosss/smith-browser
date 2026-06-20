# Test Plan: ExampleModule | rust-agent-template

## ✅ Positive Cases

| Input | Expected Output |
|-------|-----------------|
| Valid config (`timeout = 5s`) | `Ok(())` |
| Valid config with cancellation token | `Ok(())` |

## 🔄 Boundary Cases

| Input | Expected |
|-------|----------|
| `timeout = Duration::ZERO` | `Err(ExampleError::InvalidConfig)` |
| `timeout = Duration::from_secs(3601)` (>1h) | `Err(ExampleError::InvalidConfig)` |
| `timeout = Duration::from_millis(1)` | `Ok(())` or `Timeout` (depending on speed) |

## ❌ Negative Cases

| Input | Expected Error |
|-------|----------------|
| Invalid config (timeout = 0) | `ExampleError::InvalidConfig` |
| Timeout during operation | `ExampleError::Timeout` |
| Cancellation triggered | `ExampleError::Cancelled` |

## 🔍 Mandatory Checks

- [ ] On `Err`, state unchanged (idempotency)
- [ ] No duplicate events/logs
- [ ] No `unwrap()`, `panic!`, blocking in async
- [ ] Validation happens BEFORE backend call
- [ ] Cancellation checked before and during execution

## 🗓️ For `/plan`: Tests as Steps

- [ ] Create test file: `tests/integration/example_tests.rs`
- [ ] Implement positive test: `test_example_success`
- [ ] Implement boundary tests: `test_example_zero_timeout`, `test_example_large_timeout`
- [ ] Implement negative tests: `test_example_timeout`, `test_example_cancelled`
- [ ] Run `cargo test -- --nocapture`
- [ ] Run `cargo clippy -- -D warnings`