.PHONY: help setup dev deploy clean test lint install migrations shell
.DEFAULT_GOAL := help

# Variables
PYTHON := python3
PIP := pip
MANAGE := $(PYTHON) manage.py
DOCKER_IMAGE := django-app
DOCKER_TAG := latest

help: ## Show this help message
	@echo 'Usage: make [target]'
	@echo ''
	@echo 'Targets:'
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "  %-15s %s\n", $$1, $$2}'

# Setup targets
setup: ## Setup development environment
	bash setup.sh

install: ## Install dependencies
	$(PIP) install -r requirements.txt

install-dev: ## Install dependencies with dev tools
	$(PIP) install -r requirements.txt
	$(PIP) install flake8 pylint black

# Development targets
dev: ## Run development server
	$(MANAGE) runserver

migrations: ## Run database migrations
	$(MANAGE) migrate

makemigrations: ## Create new migrations
	$(MANAGE) makemigrations

createsuperuser: ## Create a new superuser
	$(MANAGE) createsuperuser

shell: ## Open Django shell
	$(MANAGE) shell

# Testing targets
test: ## Run tests
	$(MANAGE) test

test-verbose: ## Run tests with verbose output
	$(MANAGE) test --verbosity=2

lint: ## Run linting (flake8)
	flake8 django_app/

lint-strict: ## Run strict linting (pylint)
	pylint django_app/

format: ## Format code with black
	black django_app/

# Docker targets
docker-build: ## Build Docker image
	docker build -t $(DOCKER_IMAGE):$(DOCKER_TAG) .

docker-build-no-cache: ## Build Docker image without cache
	docker build --no-cache -t $(DOCKER_IMAGE):$(DOCKER_TAG) .

docker-run: ## Run Docker container
	docker run -p 8000:8000 \
		-e DEBUG=False \
		-e SECRET_KEY=dev-key \
		$(DOCKER_IMAGE):$(DOCKER_TAG)

docker-push: ## Push Docker image to registry
	docker push $(DOCKER_IMAGE):$(DOCKER_TAG)

# Docker Compose targets
compose-up: ## Start services with docker-compose
	docker-compose up

compose-down: ## Stop services
	docker-compose down

compose-logs: ## View logs
	docker-compose logs -f

compose-build: ## Build services
	docker-compose build

# Kubernetes/Minikube targets
deploy: ## Deploy to Minikube
	bash deploy.sh

clean: ## Clean up Minikube resources
	bash cleanup.sh

minikube-start: ## Start Minikube
	minikube start

minikube-stop: ## Stop Minikube
	minikube stop

minikube-status: ## Check Minikube status
	minikube status

minikube-dashboard: ## Open Minikube dashboard
	minikube dashboard

k8s-status: ## Check Kubernetes resources
	kubectl get all -n django-app

k8s-logs: ## View pod logs
	kubectl logs -f deployment/django-deployment -n django-app

k8s-port-forward: ## Port forward to service
	kubectl port-forward svc/django-service 8000:8000 -n django-app

# Utility targets
clean-pycache: ## Remove Python cache files
	find . -type d -name __pycache__ -exec rm -rf {} + 2>/dev/null || true
	find . -type f -name '*.pyc' -delete
	find . -type f -name '*.pyo' -delete

clean-all: clean-pycache ## Clean everything
	rm -rf .pytest_cache/ htmlcov/ .coverage

collectstatic: ## Collect static files
	$(MANAGE) collectstatic --noinput

check: ## Run Django system checks
	$(MANAGE) check

# Quick start helpers
quickstart-local: setup dev ## Quick start with local dev server
quickstart-docker: docker-build docker-run ## Quick start with Docker
quickstart-k8s: minikube-start deploy ## Quick start with Kubernetes

# All-in-one targets
status: ## Show project status
	@echo "=== Project Status ==="
	@echo "Django: $(shell $(PYTHON) -c 'import django; print(django.VERSION)')"
	@echo "Python: $(shell $(PYTHON) --version)"
	@echo ""
	@echo "=== Minikube Status ==="
	@minikube status || echo "Minikube not running"
	@echo ""
	@echo "=== Kubernetes Resources ==="
	@kubectl get all -n django-app 2>/dev/null || echo "No Kubernetes resources deployed"
