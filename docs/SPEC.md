# Specification

## Problem
Recruiters and reviewers need to see a deployed DevOps portfolio project that is more realistic than a static page. OpsBeacon demonstrates a small production-style monitoring system: HTTP checks, persistence, background work, containerization, CI, and cloud deployment.

## Users
Primary users are recruiters and hiring managers evaluating the portfolio. Secondary users are the project owner during local development and deployment practice.

## Core features (MVP)
1. Dashboard lists monitored services with status, uptime, response time, HTTP status, and last check. Works means `/` renders seeded monitors and their latest metrics.
2. Public monitor management API supports create, list, detail, delete, manual check, and history. Works means the documented `/api/v1/monitors` endpoints return proper status codes and JSON.
3. Manual and periodic HTTP checks record UP/DOWN, status code, latency, error, and timestamp. Works means mocked service tests cover success, timeout/error, and uptime calculation.
4. Demo mode seeds stable public HTTPS monitors idempotently. Works means `make seed` can be run repeatedly without duplicates.
5. Local runtime runs via Docker Compose with web, worker, and PostgreSQL. Works means `docker compose up --build` serves the app on `http://localhost:8000`.
6. Cloud deployment path uses Terraform and ECS. Works means Terraform validates and the repository is ready for ECR/ECS infrastructure slices.

## Later (post-MVP)
AWS VPC, ECS Fargate services, ALB, RDS PostgreSQL, CloudWatch, Route53, ACM, authentication, teams, alerts, and HTTPS automation.

## Out of scope
React/Next.js, Celery, Kubernetes, EKS, authentication, teams, and alerting are out of scope for Phase 1.

## Constraints
Python 3.13, FastAPI, SQLAlchemy 2.x, Alembic, PostgreSQL, Pydantic v2, pytest, httpx, Docker, Docker Compose, Terraform, AWS ECS/ECR, GitHub Actions, and simple server-rendered HTML/CSS.
