# OpsBeacon

Production-style uptime monitoring platform built as a DevOps portfolio project.

OpsBeacon is a public demo app for monitoring HTTP services. It uses FastAPI, PostgreSQL, Docker Compose for local development, a separate worker process, Terraform, ECS, ECR, and GitHub Actions.

## Features

- Dashboard with service status, HTTP code, latency, last check, history, and uptime percentage
- Public monitor CRUD API
- Manual `Run check` button
- Periodic worker checks
- Idempotent demo seed data for GitHub, Cloudflare, and Python
- `/health` database check and `/version` deployment metadata

## Architecture

```mermaid
flowchart TD
    Browser[Recruiter / Browser] --> ALB[Application Load Balancer]
    ALB --> Web[ECS Web Task]
    Web --> DB[(RDS PostgreSQL)]
    Worker[ECS Worker Task] --> DB
    Worker --> Sites[Monitored websites]
```

Local:

```text
Browser -> FastAPI container -> PostgreSQL container
```

## Local Development

```bash
cp .env.example .env
docker compose up --build
```

Open `http://localhost:8000`.

Useful commands:

```bash
make up
make down
make logs
make test
make lint
make migrate
make seed
make terraform-fmt
make terraform-validate
```

## API

```text
GET    /api/v1/monitors
POST   /api/v1/monitors
GET    /api/v1/monitors/{id}
DELETE /api/v1/monitors/{id}
POST   /api/v1/monitors/{id}/check
GET    /api/v1/monitors/{id}/history
GET    /health
GET    /version
```

Create a monitor:

```bash
curl -X POST http://localhost:8000/api/v1/monitors \
  -H 'Content-Type: application/json' \
  -d '{"name":"Example","url":"https://example.com"}'
```

## Database Migrations

```bash
alembic upgrade head
alembic revision --autogenerate -m "describe change"
```

The Compose web service applies migrations before starting.

## Configuration

Copy `.env.example` to `.env`. Safe variables:

```text
APP_VERSION
GIT_COMMIT
APP_ENV
DATABASE_URL
HTTP_TIMEOUT_SECONDS
WORKER_INTERVAL_SECONDS
```

Never commit production passwords, AWS credentials, SSH private keys, or `.env`.

## Tests And CI

```bash
pytest
ruff check .
docker compose config
terraform -chdir=infra/terraform fmt -check
terraform -chdir=infra/terraform validate
```

GitHub Actions runs lint, tests, Terraform validation, and Docker image build on pull requests and pushes to `main`.

## AWS V2 Infrastructure

Terraform lives in `infra/terraform`.

```bash
terraform -chdir=infra/terraform init
terraform -chdir=infra/terraform plan
```

The first infrastructure slice creates ECR repositories for the existing `web` and `worker` container images. ECS, ALB, RDS, Route53, ACM, and CloudWatch are added in separate verified slices.

## Security Considerations

- Only `http://` and `https://` monitor URLs are accepted.
- Localhost, loopback, link-local, private, reserved, multicast, and unspecified IP literals are rejected.
- TLS verification stays enabled.
- HTTP checks use a timeout.
- Local PostgreSQL is only inside Docker networking.
- The Docker image runs as a non-root user.

URL monitoring can introduce SSRF risk. V1 blocks obvious internal targets; production systems should add stricter DNS/IP resolution controls and network egress policy.

## Current Limitations

- No authentication or teams
- No alerting
- ECS, ALB, RDS, Route53, ACM, and CloudWatch are not fully provisioned yet
- Worker is a simple loop, not a distributed scheduler

See `docs/CLOUD_MIGRATION.md` for the Phase 1 migration plan.
