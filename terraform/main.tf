/*
main.tf --> root
    Job: build the platform by calling one module for each part.
    Build order (dependencies first):
        storage-S3 -> security (IAM) -> processing (Glue)
        -> querying (Athena) -> serving (Redshift) -> monitoring (CloudWatch)
*/

locals {
  # every resource name starts with this -->(supply-orders-dev-raw)
  name_prefix = "${var.project}-${var.environment}"
}

# ---------- Storage - > one bucket for each layer ----------

module "raw_bucket" {
  source      = "./modules/s3"
  bucket_name = "${local.name_prefix}-raw"
}

module "staging_bucket" {
  source      = "./modules/s3"
  bucket_name = "${local.name_prefix}-staging"
}

module "curated_bucket" {
  source      = "./modules/s3"
  bucket_name = "${local.name_prefix}-curated"
}

module "athena_results_bucket" {
  source      = "./modules/s3"
  bucket_name = "${local.name_prefix}-athena-results"
}

# -------- Processing --> glue catalog, crawler and job ----------

module "glue" {
  source              = "./modules/glue"
  name_prefix         = local.name_prefix
  raw_bucket_name     = module.raw_bucket.bucket_name
  staging_bucket_name = module.staging_bucket.bucket_name
  glue_role_arn       = module.iam.glue_role_arn
  log_group_name      = module.cloudwatch.log_group_name
}
# --------- Querying -> Athena for raw and stagig---------

module "athena" {
  source              = "./modules/athena"
  name_prefix         = local.name_prefix
  results_bucket_name = module.athena_results_bucket.bucket_name
}

# ---------- Serving: Redshift Serverless for curated ----------

module "redshift" {
  source            = "./modules/redshift"
  name_prefix       = local.name_prefix
  redshift_role_arn = module.iam.redshift_role_arn
}
# ---------- Access--> IAM roles and policies ----------------------------
module "iam" {
  source                    = "./modules/iam"
  name_prefix               = local.name_prefix
  raw_bucket_arn            = module.raw_bucket.bucket_arn
  staging_bucket_arn        = module.staging_bucket.bucket_arn
  curated_bucket_arn        = module.curated_bucket.bucket_arn
  athena_results_bucket_arn = module.athena_results_bucket.bucket_arn
  athena_workgroup_name     = module.athena.workgroup_name
}
# ---------- Monitoring --> CloudWatch logs and alarm --------------------

module "cloudwatch" {
  source        = "./modules/cloudwatch"
  name_prefix   = local.name_prefix
  glue_job_name = module.glue.job_name
}