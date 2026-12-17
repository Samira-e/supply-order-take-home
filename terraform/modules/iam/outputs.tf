/*
modules/iam/outputs.tf
    Job: what this module gives back.
        -> the role ARNs-> Glue and Redshift can use their roles
*/

output "glue_role_arn" {
  description = "ARN of the role Glue uses"
  value       = aws_iam_role.glue.arn
}

output "redshift_role_arn" {
  description = "ARN of the role Redshift uses"
  value       = aws_iam_role.redshift.arn
}