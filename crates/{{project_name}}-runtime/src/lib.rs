//! Runtime library for {{project_name}}.
//!
//! This crate isolates external dependencies (databases, HTTP clients,
//! browser automation, etc.) behind clean traits defined in `core`.

#![warn(missing_docs)]
#![warn(rust_2018_idioms)]

pub mod config;

pub use config::RuntimeConfig;