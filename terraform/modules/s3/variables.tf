/*
modules/s3/variables.tf
    Job: the inputs this module needs from outside.
    It answers 1 question:
        What changes from one bucket to another?
            -> only the name.
    Everything else (versioning, encryption, access rules) is the same
    for every bucket on purpose, so it lives inside the module.
*/

variable "bucket_name" {
  description = "Name of the S3 bucket (must be unique across all of AWS)"
  type        = string
}