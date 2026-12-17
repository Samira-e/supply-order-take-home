/*
modules/athena/main.tf
    Job: a workgroup for ad-hoc queries on the raw and staging layers,
    with query results saved in the Athena results bucket.
*/

resource "aws_athena_workgroup" "this" {
  name = "${var.name_prefix}-workgroup"

  configuration {
    result_configuration {
      output_location = "s3://${var.results_bucket_name}/results/"
    }
  }
}  