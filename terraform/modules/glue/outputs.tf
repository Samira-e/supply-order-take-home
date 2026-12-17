/*
modules/glue/outputs.tf
    Job: what this module gives back.
        -> the database name, so Athena can query the raw tables.
*/

output "database_name" {
  description = "Glue catalog database with the raw tables"
  value       = aws_glue_catalog_database.raw.name
}

output "crawler_name" {
  description = "Name of the crawler that scans the raw bucket"
  value       = aws_glue_crawler.raw.name
}
output "job_name" {
  description = "Name of the Glue job"
  value       = aws_glue_job.raw_to_staging.name
}