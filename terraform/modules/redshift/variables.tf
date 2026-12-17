/*
modules/redshift/variables.tf
    Job: the inputs this module needs.
    It answers 1 question:
        Which permissions Redshift use to read the curated bucket?
            -> the Redshift IAM role (from the IAM module)
*/

variable "name_prefix" {
  description = "Start of every resource name, e.g. supply-orders-dev"
  type        = string
}

variable "redshift_role_arn" {
  description = "IAM role Redshift uses to load the curated bucket (from the IAM module)"
  type        = string
}