# Architecture

## Stack
- Python 3.13 with FastAPI, Pydantic v2, SQLAlchemy 2.x, Alembic, httpx, pytest, Ruff.
- PostgreSQL 16 in Docker Compose for local development; RDS PostgreSQL for V2.
- Server-rendered Jinja2 templates and static CSS.
- Docker Compose services: `web`, `worker`, `db` for local development.
- V2 target: Terraform-managed AWS VPC, ECR, ECS Fargate, ALB, RDS PostgreSQL, CloudWatch, Route53, and ACM.

## Project structure
```
app/                  FastAPI application
app/api/              JSON API routes
app/core/             settings
app/db/               SQLAlchemy engine/session/base
app/models/           ORM models
app/schemas/          Pydantic request/response schemas
app/services/         monitoring, stats, URL validation
app/templates/        Jinja pages
app/static/           CSS
alembic/              database migrations
tests/                pytest suite
infra/terraform/      AWS infrastructure
docs/CLOUD_MIGRATION.md  V2 AWS migration plan
```

## Key flows
- User opens dashboard -> FastAPI queries monitors and recent checks -> Jinja renders metrics.
- User adds monitor -> URL validation -> SQLAlchemy insert -> dashboard redirect.
- User clicks Run check -> monitoring service performs `httpx.GET` -> saves `CheckResult` -> dashboard/detail redirect.
- Worker loop -> active monitors query -> same monitoring service -> sleep configured interval.

## Boundaries & integrations
Outbound HTTP calls are isolated in `app/services/monitoring.py`. URL safety checks are isolated in `app/services/url_validation.py`. There is no authentication in V1.

## Non-goals / deliberate simplifications
No Celery, distributed queue, frontend framework, Kubernetes, EKS, authentication, teams, or alerting in Phase 1.

## V2 cloud migration target
Phase 1 keeps the app boundary stable and replaces the runtime platform: Compose services map to ECS Fargate services, container images move to ECR, PostgreSQL moves to RDS, logs/metrics move to CloudWatch, and public traffic moves through Route53, ACM, and an Application Load Balancer.
