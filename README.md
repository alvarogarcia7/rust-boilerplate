# Rust Application Boilerplate

A well-structured Rust project boilerplate with two crates: a library (`lib`) and a binary application (`app`).

## Project Structure

```
.
├── lib/              # Library crate with core functionality
│   ├── src/
│   └── Cargo.toml
├── app/              # Binary application crate
│   ├── src/
│   │   ├── bin/
│   │   │   └── main.rs
│   │   └── lib.rs
│   └── Cargo.toml
├── makefiles/        # Modular makefiles organized by technology
│   ├── rust.mk       # Rust build, format, doc targets
│   ├── clippy.mk     # Linting targets
│   ├── test.mk       # Testing targets
│   ├── app.mk        # Application-specific targets
│   └── meta.mk       # Project initialization and verification
├── .github/          # GitHub Actions CI/CD pipeline
├── Makefile          # Root makefile that includes all modular makefiles
├── Cargo.toml        # Workspace configuration
└── README.md         # This file
```

## Makefiles Organization

The project uses modular makefiles organized by technology and responsibility:

- **rust.mk** - Rust toolchain targets (build, format, documentation)
- **clippy.mk** - Code linting and quality checks
- **test.mk** - Testing targets
- **app.mk** - Application-specific operations
- **meta.mk** - Project initialization and verification

## Getting Started

### Build the project

```bash
make build           # Debug build
make build-release   # Release build
```

### Run tests

```bash
make test            # Run unit and integration tests
make test-all        # Run all tests including expensive tests
```

### Code quality

```bash
make format          # Format code with cargo fmt
make format-check    # Check if code is properly formatted
make clippy          # Run Clippy linter
make all             # Run all quality checks
```

### Run the application

```bash
make run             # Build and run the application
```

### Documentation

```bash
make doc             # Generate documentation
```

### Initialize development environment

```bash
make init            # Install hooks and run initial checks
```

## Requirements

- Rust 1.70+
- Make

## Development

### Adding Dependencies

Edit `Cargo.toml` files in respective crates:
- Library dependencies in `lib/Cargo.toml`
- Application dependencies in `app/Cargo.toml`
- Workspace-level dependencies in the root `Cargo.toml`

### Code Style

The project enforces:
- Code formatting via `cargo fmt`
- Linting via `clippy` with warnings treated as errors
- Tests via `cargo test`

## License

MIT
