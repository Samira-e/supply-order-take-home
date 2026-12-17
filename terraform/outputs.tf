/*
outputs.tf --> root
    Job: show the key ARNs and endpoints after the platform is built
*/

output "raw_bucket_arn" {
  value = module.raw_bucket.bucket_arn
}

output "staging_bucket_arn" {
  value = module.staging_bucket.bucket_arn
}

output "curated_bucket_arn" {
  value = module.curated_bucket.bucket_arn
}

output "glue_database_name" {
  value = module.glue.database_name
}

output "glue_job_name" {
  value = module.glue.job_name
}

output "athena_workgroup_name" {
  value = module.athena.workgroup_name
}

output "redshift_endpoint" {
  value = module.redshift.endpoint
}

output "glue_role_arn" {
  value = module.iam.glue_role_arn
}

output "redshift_role_arn" {
  value = module.iam.redshift_role_arn
}