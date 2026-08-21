# Tasks

<!-- The working board. Agents read this at session start and update it as work happens. -->
<!-- A task = ID, title, phase ref, and VERIFY line (how we know it's done). No VERIFY = not a task yet. -->
<!-- Keep Now at exactly 0-1 tasks. Multi-tasking is how plans die. -->
<!-- Branch naming maps to tasks: <type>/T-012-short-slug (see AGENTS.md → Git workflow). -->

## Now

## Next (max 5, ordered)

## Backlog
T-006 · Add AWS network and ECR foundations · (Phase 1)
  VERIFY: `terraform plan` shows VPC, subnet, security group, and ECR resources with no ECS or RDS resources yet.
  BRANCH: `feat/T-006-aws-foundations`
T-007 · Publish web and worker images to ECR from CI · (Phase 1)
  VERIFY: GitHub Actions builds both images and pushes ECR tags using OIDC with no static AWS keys.
  BRANCH: `ci/T-007-ecr-publish`
T-008 · Run web service on ECS Fargate behind ALB · (Phase 1)
  VERIFY: ALB target group reports healthy web tasks and `/health` returns 200 through the ALB DNS name.
  BRANCH: `feat/T-008-ecs-web-alb`
T-009 · Move runtime database config to RDS and managed secrets · (Phase 1)
  VERIFY: ECS tasks connect to RDS with no database password stored in the repo, image, or Terraform variables file.
  BRANCH: `feat/T-009-rds-secrets`
T-010 · Run worker service on ECS Fargate with CloudWatch logs · (Phase 1)
  VERIFY: worker logs appear in CloudWatch and scheduled checks create `check_results` rows in RDS.
  BRANCH: `feat/T-010-ecs-worker-cloudwatch`
T-011 · Attach Route53, ACM, and production alarms · (Phase 1)
  VERIFY: the public domain serves HTTPS and alarms cover ALB 5xx, unhealthy targets, ECS task failures, and RDS storage/CPU.
  BRANCH: `feat/T-011-route53-acm-alarms`

## Done
<!-- Move here with completion date, newest on top: -->
<!-- 2026-07-14 · T-011 · Title -->
2026-08-21 · T-005 · Prepare repo for Terraform and ECS
  VERIFY: single-host deployment files are removed; Terraform ECR skeleton validates; CI runs Terraform validation.
2026-08-21 · T-002 · Add Terraform/ECS V2 plan
  VERIFY: docs describe Terraform, VPC, ECR, ECS Fargate, ALB, RDS, CloudWatch, Route53, and ACM migration tasks.
2026-08-21 · T-004 · Ignore local docs and skills directories
  VERIFY: `git check-ignore docs/example.md skills/example/SKILL.md` exits 0.
2026-08-21 · T-001 · Implement OpsBeacon V1
  VERIFY: `.venv/bin/pytest` passed 10 tests; `.venv/bin/ruff check .` passed; `docker compose config` passed; `docker compose up --build -d` started db/web/worker; `curl --fail http://localhost:8000/`, `/health`, and `/version` passed.

## Parked / blocked
<!-- Waiting on decision/external thing. Note WHAT unblocks it. -->
