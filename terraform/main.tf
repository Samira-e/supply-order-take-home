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

# ---------- Storage: one bucket for each layer ----------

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