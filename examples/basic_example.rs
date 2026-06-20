//! Basic example demonstrating {{project_name}} usage.

use anyhow::Result;

#[tokio::main]
async fn main() -> Result<()> {
    println!("{{project_name}} basic example");
    println!("Version: {}", {{project_name_underscores}}_core::VERSION);

    // TODO: Add example usage
    Ok(())
}