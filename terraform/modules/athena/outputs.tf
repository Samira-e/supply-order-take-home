/*
modules/athena/outputs.tf
    Job: what this module gives back.
        -> the workgroup name(analysts know where to run queries)
*/

output "workgroup_name" {
  description = "Athena workgroup for ad-hoc queries"
  value       = aws_athena_workgroup.this.name
}