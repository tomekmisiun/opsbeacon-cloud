# Infrastructure

Terraform for OpsBeacon V2 lives in `infra/terraform`.

```bash
terraform -chdir=infra/terraform init
terraform -chdir=infra/terraform fmt -check
terraform -chdir=infra/terraform validate
terraform -chdir=infra/terraform plan
```

The first slice creates ECR repositories for the existing `web` and `worker` images. ECS, ALB, RDS, Route53, ACM, and CloudWatch should be added as separate verified slices.
