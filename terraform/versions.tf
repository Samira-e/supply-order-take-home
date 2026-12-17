/*
versions.tf
    Job: what Terraform needs before it can start.
    It answers 3 questions:
        1. Which Terraform version can run this code?
        2. Which provider (AWS plugin) is needed, and which version?
        3. How should the provider connect, and which tags go on every resource?
*/

# 1. Which Terraform version can run this code?
# 2. Which provider is needed, and which version?
#    "~> 5.0" = any 5.x version (bug fixes), but not 6.0 (no breaking changes).
terraform {
  required_version = ">= 1.6"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# 3. How should the provider connect, and which tags go on every resource?
#    default_tags adds environment, owner and project tags to every resource.
provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      environment = var.environment
      owner       = var.owner
      project     = var.project
    }
  }
}