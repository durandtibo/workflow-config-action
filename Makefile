SHELL = /bin/bash

# .make/ is not exported in the release archive (see .gitattributes), so skip it when it is missing.
-include .make/all.mk

.PHONY: check-export
check-export: ## Check that the archive has the files the action needs and ignores the unused directories
	./dev/check_export.sh

.PHONY: check-cases
check-cases: ## Check that every case of tests/cases.json is well formed
	./dev/check_cases.sh

.PHONY: check-readme
check-readme: ## Check that the README inputs and outputs match action.yaml
	./dev/check_readme.sh

.PHONY: all
all: format lint check-export check-cases check-readme ## Format, lint and run the local checks

.PHONY: test
test: check-export check-cases check-readme ## Run the local checks (the action itself is tested by ci-action.yaml in CI)

.PHONY: clean
clean: ## Nothing to clean: the repository has no build artifacts
	@echo "Nothing to clean."
