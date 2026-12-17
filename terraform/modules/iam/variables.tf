/*
modules/iam/variables.tf
    Job: the inputs this module needs.
        -> the bucket ARNs (from the S3 module) and the Athena workgroup name.
*/

variable "name_prefix" {
  description = "Start of every resource name, e.g. supply-orders-dev"
  type        = string
}

variable "raw_bucket_arn" {
  description = "ARN of the raw bucket"
  type        = string
}

variable "staging_bucket_arn" {
  description = "ARN of the staging bucket"
  type        = string
}

variable "curated_bucket_arn" {
  description = "ARN of the curated bucket"
  type        = string
}

variable "athena_results_bucket_arn" {
  description = "ARN of the Athena results bucket"
  type        = string
}

variable "athena_workgroup_name" {
  description = "Name of the Athena workgroup"
  type        = string
}