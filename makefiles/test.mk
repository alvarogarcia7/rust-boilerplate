# Targets for testing

test: ## Run unit and integration tests
	cargo test --all --all-features --tests
.PHONY: test

test-expensive: ## Run expensive (ignored) tests
	cargo test -- --ignored
.PHONY: test-expensive

test-all: test test-expensive ## Run all tests (standard and expensive)
.PHONY: test-all
