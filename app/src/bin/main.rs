use clap::Parser;
use log::info;

#[derive(Parser)]
#[command(name = "app")]
#[command(about = "A Rust application", long_about = None)]
struct Args {
    /// Enable verbose output
    #[arg(short, long)]
    verbose: bool,
}

fn main() {
    env_logger::init();

    let args = Args::parse();

    if args.verbose {
        info!("Running in verbose mode");
    }

    info!("Application started");
    println!("Hello from the application!");
}
