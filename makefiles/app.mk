# Targets for application-specific operations

run: build ## Run the application
	cargo run --release --bin app
.PHONY: run

pre-commit:
	prek run --all-files
.PHONY: pre-commit
