# Contract: ExampleModule | rust-agent-template

## 🔹 Requirements (BEFORE call)

- `config.timeout` must be `> Duration::ZERO`
- `config.timeout` must be `<= Duration::from_secs(3600)` (1 hour max)
- `config` must be initialized

## 🔸 Guarantees (AFTER)

**If `Ok(())`:**
- Operation completed successfully
- State may have changed (depending on implementation)

**If `Err(ExampleError::InvalidConfig)`:**
- State DOES NOT change
- Error detected during validation (before backend call)

**If `Err(ExampleError::Timeout)`:**
- State DOES NOT change
- Operation exceeded timeout

**If `Err(ExampleError::Cancelled)`:**
- State DOES NOT change
- Operation was cancelled via `CancellationToken`

## 🚫 Prohibitions

- ❌ Using `unwrap()`, `expect()`, `panic!` in any implementation
- ❌ Global mutable state without `Arc` + `Mutex`
- ❌ Changing config inside function
- ❌ Silent failures (all errors must be explicit)

## ⚡ Failures

| Scenario | Error Type | Behavior |
|----------|-----------|----------|
| `timeout = Duration::ZERO` | `ExampleError::InvalidConfig` | Validation before backend |
| `timeout > 1 hour` | `ExampleError::InvalidConfig` | Validation before backend |
| Operation timeout | `ExampleError::Timeout` | State unchanged |
| Cancellation | `ExampleError::Cancelled` | State unchanged |

## 🗓️ For `/plan`: Key Validation Checkpoints

- [x] Input validation happens in `src/core/example.rs` → `validate_example_config()`
- [x] Events/logs sent via `tracing::info!()` / `tracing::error!()`
- [x] Errors handled via `ExampleError` (`thiserror`), not `panic!`