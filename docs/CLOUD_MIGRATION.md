# V2 Cloud Migration

Phase 1 moves OpsBeacon from local Docker Compose development to managed AWS services while keeping the application API and database model stable.

## Target Architecture

```text
Internet
  -> Route53
  -> ACM certificate
  -> Application Load Balancer
  -> ECS Fargate web service
  -> RDS PostgreSQL

ECS Fargate worker service
  -> RDS PostgreSQL
  -> monitored public HTTP(S) sites

CI
  -> ECR image repositories
  -> ECS service deployment

CloudWatch
  <- ECS logs
  <- ALB metrics
  <- RDS metrics
```

## Migration Tasks

1. Add the Terraform project skeleton for remote-state-ready AWS infrastructure.
   VERIFY: `terraform fmt -check` and `terraform validate` pass for an empty-but-valid root module.

2. Provision network and registry foundations: VPC, public/private subnets, security groups, and ECR repositories for `web` and `worker`.
   VERIFY: `terraform plan` shows only VPC, subnet, security group, and ECR resources with no ECS or RDS resources yet.

3. Publish application images from CI to ECR.
   VERIFY: GitHub Actions builds both images and pushes tags using OIDC, without static AWS keys.

4. Run the web container on ECS Fargate behind an ALB.
   VERIFY: the ALB target group reports healthy web tasks and `/health` returns 200 through the ALB DNS name.

5. Move PostgreSQL to RDS and inject runtime configuration through managed secrets.
   VERIFY: ECS tasks connect to RDS with no database password stored in the repo, image, or Terraform variables file.

6. Run the worker as a separate ECS Fargate service.
   VERIFY: worker logs appear in CloudWatch and scheduled checks create `check_results` rows in RDS.

7. Attach Route53, ACM, and CloudWatch alarms.
   VERIFY: the public domain serves HTTPS and alarms cover ALB 5xx, unhealthy targets, ECS task failures, and RDS storage/CPU.

## Boundaries

- V2 infrastructure lives under Terraform and CI tasks; the FastAPI routes remain public demo routes unless a later auth phase changes the spec.
- Kubernetes, EKS, Celery, and multi-tenant teams stay out of Phase 1.
- Local development continues to use Docker Compose.
