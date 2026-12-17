/*
variables.tf
    Job: list the settings that can change between environments (dev, staging, prod).
    It answers 3 questions for each setting:
        1. What is it called?
        2. What type of value is it? (here: all text, "string")
        3. What does it mean? (the description)
    The actual values are set in terraform.tfvars.
*/

variable "aws_region" {
  description = "AWS region where all resources are created"
  type        = string
}

variable "environment" {
  description = "Environment name: dev, staging or prod"
  type        = string
}

variable "project" {
  description = "Project name, used in resource names and tags"
  type        = string
}

variable "owner" {
  description = "Team that owns these resources, used in tags"
  type        = string
}