/*
modules/glue/main.tf
    Job: find, catalog and process the raw data.
        1. Catalog database: holds the table definitions
        2. Crawler: scans the raw bucket and creates one table per CSV
        3. Job: reads the raw data and writes it to staging
*/

# --------------1. Catalog database (Glue and Athena names can't contain "-")--------
resource "aws_glue_catalog_database" "raw" {
  name = replace("${var.name_prefix}_raw", "-", "_")
}

# ------------------------------2. Crawler-------------------------
resource "aws_glue_crawler" "raw" {
  name          = "${var.name_prefix}-raw-crawler"
  role          = var.glue_role_arn
  database_name = aws_glue_catalog_database.raw.name

  s3_target {
    path = "s3://${var.raw_bucket_name}/data/"
  }
}

# -----------------------3. Job----------------------------------
resource "aws_glue_job" "raw_to_staging" {
  name              = "${var.name_prefix}-raw-to-staging"
  role_arn          = var.glue_role_arn
  glue_version      = "5.0"
  worker_type       = "G.1X"
  number_of_workers = 2

  command {
    script_location = "s3://${var.raw_bucket_name}/scripts/raw_to_staging.py"
  }

  default_arguments = {
    "--source_path"                      = "s3://${var.raw_bucket_name}/data/"
    "--target_path"                      = "s3://${var.staging_bucket_name}/"
    "--enable-metrics"                   = "true"
    "--enable-continuous-cloudwatch-log" = "true"
    "--continuous-log-logGroup"          = var.log_group_name
  }
}