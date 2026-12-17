/*
modules/cloudwatch/variables.tf
    Job: the inputs this module needs.
        -> the Glue job name (the alarm knows which job to watch)
*/

variable "name_prefix" {
  description = "Start of every resource name, e.g. supply-orders-dev"
  type        = string
}

variable "glue_job_name" {
  description = "Name of the Glue job to watch"
  type        = string
}