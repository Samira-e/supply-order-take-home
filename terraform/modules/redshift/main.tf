/*
modules/redshift/main.tf
    Job: the warehouse for the curated layer (reporting).
        1. Namespace: the data side, with the IAM role to load from S3
        2. Workgroup: the compute side (power to run queries)
*/

# 1. Namespace: the data side
resource "aws_redshiftserverless_namespace" "this" {
  namespace_name = "${var.name_prefix}-namespace"
  iam_roles      = [var.redshift_role_arn]
}

# 2. Workgroup: the compute side
resource "aws_redshiftserverless_workgroup" "this" {
  workgroup_name = "${var.name_prefix}-workgroup"
  namespace_name = aws_redshiftserverless_namespace.this.namespace_name
  base_capacity  = 8 # smallest size; the default (128) costs much more
}