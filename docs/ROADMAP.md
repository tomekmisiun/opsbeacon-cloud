# Roadmap

## Phase 0 - OpsBeacon V1
Goal: complete public demo uptime monitor runnable locally with Docker Compose.
Exit criteria:
- [x] `docker compose up --build` serves the dashboard on `http://localhost:8000`.
- [x] API supports monitor CRUD, manual checks, history, `/health`, and `/version`.
- [x] Worker periodically checks active monitors.
- [x] `pytest`, `ruff check .`, and `docker compose config` pass.
- [x] README documents local use, security, limitations, and V2 path.

## Phase 1 - V2 Cloud Migration
Goal: move from single-host Compose to managed AWS infrastructure.
Exit criteria:
- [ ] Terraform provisions VPC, ECS Fargate, ALB, RDS, ECR, CloudWatch, Route53, and ACM.
- [ ] CI can build and publish images safely.
- [ ] Deployment uses managed secrets and no hardcoded credentials.

Planned slices:
- Terraform skeleton and AWS foundation modules.
- ECR publishing through GitHub Actions OIDC.
- ECS web service behind an ALB.
- RDS PostgreSQL with managed secrets.
- ECS worker service and CloudWatch operations.
- Route53, ACM, and production alarms.
