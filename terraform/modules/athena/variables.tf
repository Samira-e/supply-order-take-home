/*
modules/athena/variables.tf
    Job: the inputs this module needs.
    It answers 1 question:
        Where should Athena save query results?
            -> the Athena results bucket (from the S3 module).
*/

variable "name_prefix" {
  description = "Start of every resource name, e.g. supply-orders-dev"
  type        = string
}

variable "results_bucket_name" {
  description = "Bucket where Athena saves query results"
  type        = string
}