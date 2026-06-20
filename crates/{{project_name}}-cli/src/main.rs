//! CLI entrypoint for {{project_name}}.

use anyhow::Result;
use clap::Parser;
use tracing_subscriber::{layer::SubscriberExt, util::SubscriberInitExt};
use {{project_name_underscores}}_core::VERSION;

/// {{project_name}} CLI
#[derive(Parser, Debug)]
#[command(author, version, about, long_about = None)]
struct Args {
    /// Enable verbose logging
    #[arg(short, long, default_value_t = false)]
    verbose: bool,
}

#[tokio::main]
async fn main() -> Result<()> {
    let args = Args::parse();

    // Initialize tracing
    tracing_subscriber::registry()
        .with(tracing_subscriber::EnvFilter::try_from_default_env()
            .unwrap_or_else(|_| {
                if args.verbose {
                    "debug".into()
                } else {
                    "info".into()
                }
            }))
        .with(tracing_subscriber::fmt::layer())
        .init();

    tracing::info!("Starting {{project_name}} v{}", {{project_name}}_core::VERSION);

    // TODO: Implement CLI logic
    println!("{{project_name}} CLI is ready!");

    Ok(())
}