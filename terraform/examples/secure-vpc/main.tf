terraform {
  required_version = ">= 1.7, < 2.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "= 6.74.0"
    }
  }
}

# No backend, remote data sources, credentials or API commands in this root.
# Mock tests supply fictional values. Live use requires a separate approved root.
provider "aws" {
  region              = var.region
  allowed_account_ids = [var.expected_account_id]
}

variable "region" {
  description = "Illustrative AWS Region for the design."
  type        = string
  default     = "ap-northeast-1"
}

variable "expected_account_id" {
  description = "Explicit AWS account allowlist value; only fictional input used in mock tests."
  type        = string
  validation {
    condition     = can(regex("^[0-9]{12}$", var.expected_account_id))
    error_message = "Provide a 12-digit account identifier."
  }
}

module "vpc" {
  source             = "../../modules/vpc"
  name_prefix        = "aep-sandbox-supplier-tky"
  vpc_cidr           = "10.60.0.0/16"
  availability_zones = ["ap-northeast-1a", "ap-northeast-1c"]
  supplier_cidr      = "203.0.113.0/24"
  tags = {
    Project            = "aws-enterprise-architecture-playbook"
    Environment        = "sandbox"
    Owner              = "cloud-platform-team"
    CostCenter         = "training"
    ManagedBy          = "Terraform"
    CaseID             = "D1-001"
    DataClassification = "Fictional"
    Expiry             = "not-deployed"
  }
}

output "subnet_cidrs" {
  description = "Illustrative subnet layout."
  value       = module.vpc.subnet_cidrs
}
