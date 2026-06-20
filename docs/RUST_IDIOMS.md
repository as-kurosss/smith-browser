# Rust Coding Standards

## Error Handling

### Library Code (`src/`)
```rust
use thiserror::Error;

#[derive(Debug, Error)]
pub enum MyError {
    #[error("Invalid input: {0}")]
    InvalidInput(String),
    
    #[error("Operation timeout after {0:?}")]
    Timeout(std::time::Duration),
}

pub fn do_something() -> Result<(), MyError> {
    // ...
}
```

### Application Code (`main.rs`)
```rust
use anyhow::{Context, Result};

fn main() -> Result<()> {
    let config = load_config()
        .context("Failed to load configuration")?;
    // ...
    Ok(())
}
```

### Prohibited
```rust
// ❌ NEVER in library code
let x = value.unwrap();
let y = option.expect("message");
panic!("something went wrong");
```

## Types & Borrowing

### Function Arguments
```rust
// ✅ Prefer &str
fn process_name(name: &str) -> Result<(), Error> { }

// ❌ Avoid String (unless ownership needed)
fn process_name(name: String) -> Result<(), Error> { }
```

### Shared State
```rust
use std::sync::{Arc, Mutex};

// ✅ Thread-safe shared state
let state = Arc::new(Mutex::new(MyState::new()));
```

### Derive Macros
```rust
#[derive(Debug, Clone, PartialEq, Serialize, Deserialize)]
pub struct MyStruct {
    pub field: String,
}
```

## Async Patterns

### Tokio Runtime
```rust
#[tokio::main]
async fn main() -> Result<(), Error> {
    // ...
}
```

### Blocking Operations
```rust
// ✅ Offload blocking work
let result = tokio::task::spawn_blocking(|| {
    // blocking code here
    compute_heavy()
})
.await??;
```

### Cancellation
```rust
use tokio_util::sync::CancellationToken;

async fn operation(token: CancellationToken) -> Result<(), Error> {
    tokio::select! {
        _ = token.cancelled() => return Err(Error::Cancelled),
        result = do_work() => result,
    }
}
```

## Logging

```rust
use tracing::{info, error, debug};

pub fn process() -> Result<(), Error> {
    info!("Starting process");
    debug!("Details: {:?}", data);
    
    if let Err(e) = do_something() {
        error!("Failed: {}", e);
        return Err(e);
    }
    
    Ok(())
}
```

## Testing

### Unit Tests
```rust
#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_valid_input() {
        let result = process("valid");
        assert!(result.is_ok());
    }

    #[test]
    fn test_invalid_input() {
        let result = process("");
        assert!(matches!(result, Err(Error::InvalidInput(_))));
    }
}
```

### Async Tests
```rust
#[cfg(test)]
mod tests {
    use super::*;

    #[tokio::test]
    async fn test_async_operation() {
        let result = async_op().await;
        assert!(result.is_ok());
    }
}
```

## Code Quality Checklist

- [ ] No `unwrap()`, `expect()`, `panic!` in library code
- [ ] All public items have doc comments (`///`)
- [ ] `cargo clippy -- -D warnings` passes
- [ ] `cargo fmt` applied
- [ ] Tests cover positive, negative, boundaries