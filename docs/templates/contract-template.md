# Contract: [Function/Module]

## 🔹 Requirements (BEFORE call)

- `param` must satisfy [condition]
- Configuration must be valid: [constraints]
- Cancellation token must be initialized

## 🔸 Guarantees (AFTER)

**If `Ok`:**
- [what changes]
- [side effects]

**If `Err`:**
- State DOES NOT change
- [specific guarantees per error type]

## 🚫 Prohibitions

- ❌ Using `unwrap()`, `expect()`, `panic!`
- ❌ Global mutable state without `Arc` + `Mutex`
- ❌ [other prohibitions]

## ⚡ Failures

| Scenario | Error Type | Behavior |
|----------|-----------|----------|
| Timeout | `Error::Timeout` | State unchanged |
| Cancellation | `Error::Cancelled` | State unchanged |
| Invalid input | `Error::InvalidInput` | Validation before backend |

## 🗓️ For `/plan`: Key Validation Checkpoints

- [ ] Input validation happens [where]
- [ ] Events/logs sent [when]
- [ ] Errors handled via [type], not `panic!`