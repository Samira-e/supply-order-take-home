/*
modules/redshift/outputs.tf
    Job: what this module gives back.
    -> the endpoint, so tools can connect to Redshift
*/

output "endpoint" {
  description = "Address that tools use to connect to Redshift"
  value       = aws_redshiftserverless_workgroup.this.endpoint[0].address
}