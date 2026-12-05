CLUSTER     ?= lab
KIND_CONFIG ?= cluster/kind-config.yaml
LAB         ?= 01-example
LAB_DIR     := labs/$(LAB)

.DEFAULT_GOAL := help
.PHONY: help cluster-up lab verify lint clean

help: ## List the targets
	@grep -E '^[a-z-]+:.*## ' $(MAKEFILE_LIST) | awk -F':.*## ' '{printf "  %-12s %s\n", $$1, $$2}'

cluster-up: ## Create the local kind cluster
	kind create cluster --name $(CLUSTER) --config $(KIND_CONFIG)

lab: ## Apply the manifests of LAB (default: 01-example)
	kubectl apply -f $(LAB_DIR)/manifests/

verify: ## Run the verify script of LAB
	$(LAB_DIR)/scripts/verify.sh

lint: ## Run the same checks as CI
	yamllint --strict .
	shellcheck $$(git ls-files '*.sh')
	markdownlint '**/*.md'

clean: ## Delete the local kind cluster
	kind delete cluster --name $(CLUSTER)
