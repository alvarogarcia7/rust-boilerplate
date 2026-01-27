# Agent Instructions

This document provides guidelines for AI agents working with this Rust codebase.

## Commands

### Formatting
```bash
cargo fmt
```
Formats all Rust code according to rustfmt rules. Run this before committing.

### Linting
```bash
cargo clippy --all-targets -- -D warnings
```
Runs Clippy linter on all targets (bins, libs, tests, examples, benches) with warnings treated as errors. All clippy warnings must be resolved before committing.

### Testing
```bash
cargo test
```
Runs all tests in the workspace. All tests must pass before committing.

### Single Test File
```bash
cargo test --test <test_name>
```
Run a specific integration test file.

### Single Unit Test
```bash
cargo test <test_function_name>
```
Run a specific test function by name.

### Check Without Building
```bash
cargo check
```
Quick validation that code compiles without producing artifacts.

## Pre-Commit Quality Gates

**REQUIRED**: Before committing any code changes, all three quality checks must pass:

1. **Format Check**: `cargo fmt -- --check` (or run `cargo fmt` to auto-fix)
2. **Lint Check**: `cargo clippy --all-targets -- -D warnings` (must resolve all warnings)
3. **Test Check**: `cargo test` (all tests must pass)

Commits should not be made unless all three gates pass successfully.

## Safety & Permissions

### Allowed Without Asking
- Read files and analyze code
- Run `cargo check` to validate compilation
- Run `cargo fmt` to format code
- Run `cargo clippy` for linting
- Run `cargo test` or specific tests (e.g., `cargo test <test_name>`)
- Create or modify source files (`.rs`), test files, and documentation
- Update `Cargo.toml` for dependency version changes or feature flags
- Installing new packages or dependencies (`cargo add`, modifying dependencies in `Cargo.toml`)
- Running full project builds (`cargo build`, `cargo build --release`)
- Modifying CI/CD configuration files
- Modifying build scripts (`build.rs`)
- Running benchmarks (`cargo bench`)

### Ask First
- Publishing crates (`cargo publish`)
- Git operations that modify remote state (`git push`, `git push --force`)


## Code Conventions

### Rust Style Guide
Follow the [official Rust style guide](https://doc.rust-lang.org/nightly/style-guide/) and rustfmt defaults:
- Use 4 spaces for indentation
- Maximum line width of 100 characters
- Use snake_case for functions, variables, and modules
- Use CamelCase for types, traits, and enum variants
- Use SCREAMING_SNAKE_CASE for constants and statics

### Idiomatic Patterns
- **Error Handling**: Use `Result<T, E>` for recoverable errors and `Option<T>` for nullable values. Prefer `?` operator for error propagation.
- **Ownership**: Follow Rust ownership rules. Prefer borrowing (`&T`, `&mut T`) over cloning when possible.
- **Iterators**: Use iterator methods (`map`, `filter`, `fold`) instead of manual loops when appropriate.
- **Pattern Matching**: Use exhaustive pattern matching; avoid catch-all patterns when specific variants should be handled.
- **Documentation**: Add doc comments (`///`) for public APIs, including examples where helpful.
- **Naming**: Use descriptive names; avoid abbreviations unless widely understood.
- **Modules**: Organize code into logical modules; use `mod.rs` or single-file modules as appropriate.
- **Unsafe**: Avoid `unsafe` code unless absolutely necessary; document safety invariants.
- **Generics**: Prefer trait bounds in `where` clauses for complex generic signatures.
- **Lifetimes**: Use explicit lifetime annotations only when the compiler cannot infer them.

### Code Organization
- Keep functions small and focused on a single responsibility
- Group related functionality into modules
- Place unit tests in the same file using `#[cfg(test)]` modules
- Place integration tests in the `tests/` directory
- Use `examples/` directory for example usage code

## Architecture Overview

This section should be updated as the project architecture evolves.

### Project Structure
```
├── src/
│   ├── lib.rs or main.rs    # Entry point
│   └── ...                   # Module files
├── tests/                    # Integration tests
├── examples/                 # Example programs
├── benches/                  # Benchmarks
└── Cargo.toml               # Package manifest
```

### Key Components
- To be documented as the architecture develops

### Design Patterns
- To be documented as patterns emerge

## Testing Practices

### Test Organization
- **Unit Tests**: Place in the same file as the code being tested within `#[cfg(test)]` modules
- **Integration Tests**: Place in `tests/` directory, each file is a separate integration test crate
- **Doc Tests**: Include examples in documentation comments that serve as tests

### Test Naming
- Use descriptive test names that explain what is being tested
- Prefix with `test_` (automatically added by `#[test]` macro)
- Example: `test_parse_valid_input()`, `test_returns_error_on_invalid_data()`

### Test Coverage
- Write tests for all public APIs
- Test edge cases, error conditions, and happy paths
- Use `#[should_panic]` for tests that verify panic conditions
- Use `Result<(), Error>` return type for tests that use `?` operator

### Test Helpers
- Create helper functions to reduce boilerplate in tests
- Use `fixtures/` directory for test data files
- Consider using `proptest` or `quickcheck` for property-based testing

### Assertions
- Use appropriate assertion macros: `assert!`, `assert_eq!`, `assert_ne!`
- Provide meaningful failure messages with `assert!(condition, "message")`
- Use `pretty_assertions` crate for better diff output (if available)

## Notes for AI Agents

- Always run the pre-commit quality gates before stating that implementation is complete
- When making changes, ensure backwards compatibility unless explicitly asked to make breaking changes
- Prefer small, focused changes over large refactors
- Add tests for new functionality or bug fixes
- Update documentation when changing public APIs
- Check existing code patterns before introducing new approaches
