variable "project" {
  type        = string
  description = "Project name used in AWS resource names."
  default     = "opsbeacon"
}

variable "environment" {
  type        = string
  description = "Deployment environment name."
  default     = "prod"
}

variable "aws_region" {
  type        = string
  description = "AWS region for OpsBeacon V2."
  default     = "eu-central-1"
}
