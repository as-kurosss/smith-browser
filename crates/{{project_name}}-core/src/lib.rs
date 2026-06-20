//! Core library for {{project_name}}.
//!
//! This crate contains pure business logic, types, and traits.
//! It has NO knowledge of backends, CLI, or external integrations.
//!
//! # Architecture
//!
//! - All public types must derive `Debug`, `Clone`, `Serialize`, `Deserialize`
//! - Errors use `thiserror`
//! - No `unwrap()`, `expect()`, or `panic!` in library code
//! - Async operations use `tokio`

#![warn(missing_docs)]
#![warn(rust_2018_idioms)]

pub mod error;

pub use error::CoreError;

/// Core version
pub const VERSION: &str = env!("CARGO_PKG_VERSION");