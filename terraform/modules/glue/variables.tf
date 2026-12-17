/*
modules/glue/variables.tf
    Job: the inputs this module needs.
    It answers 2 questions:
        1. Where is the data? -> the raw bucket (input) and the staging bucket (output)
        2. Which permissions does Glue use? -> the Glue IAM role (from the IAM module)
*/

variable "name_prefix" {
  description = "Start of every resource name, e.g. supply-orders-dev"
  type        = string
}

variable "raw_bucket_name" {
  description = "Bucket the crawler scans and the job reads from"
  type        = string
}

variable "staging_bucket_name" {
  description = "Bucket the job writes cleaned data to"
  type        = string
}

variable "glue_role_arn" {
  description = "IAM role that the crawler and job use (from the IAM module)"
  type        = string
}
variable "log_group_name" {
  description = "CloudWatch log group for the job's logs"
  type        = string
}