.PHONY: up down logs test lint migrate revision seed compose-check terraform-fmt terraform-validate terraform-plan

up:
	docker compose up --build

down:
	docker compose down

logs:
	docker compose logs -f

test:
	pytest

lint:
	ruff check .

migrate:
	alembic upgrade head

revision:
	alembic revision --autogenerate -m "$(m)"

seed:
	python -m app.seed

compose-check:
	docker compose config

terraform-fmt:
	terraform -chdir=infra/terraform fmt -check

terraform-validate:
	terraform -chdir=infra/terraform validate

terraform-plan:
	terraform -chdir=infra/terraform plan