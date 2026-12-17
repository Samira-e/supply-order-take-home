/*
modules/cloudwatch/outputs.tf
    Job: what this module gives back
        -> the log group name ( the Glue job writes its logs there)
*/

output "log_group_name" {
  description = "Log group for the Glue job"
  value       = aws_cloudwatch_log_group.glue.name
}