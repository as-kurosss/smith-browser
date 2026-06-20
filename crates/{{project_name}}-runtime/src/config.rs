//! Runtime configuration.

use serde::{Deserialize, Serialize};

/// Runtime configuration.
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct RuntimeConfig {
    /// Enable verbose logging
    #[serde(default)]
    pub verbose: bool,
}

impl Default for RuntimeConfig {
    fn default() -> Self {
        Self { verbose: false }
    }
}