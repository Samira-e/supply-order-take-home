# Terraform

AWS lakehouse for the pipeline. Reviewed as code only (not applied).

## Modules

- s3: raw, staging, curated and Athena results buckets
- glue: catalog, crawler and job (raw → staging)
- athena: workgroup for queries on raw and staging
- redshift: Serverless namespace and workgroup for curated
- iam: roles and policies (least privilege)
- cloudwatch: log group and alarm for Glue job failure

## How to run

    cd terraform
    terraform init -backend=false
    terraform validate

## Assumptions

- The S3 state bucket and DynamoDB lock table already exist
- Redshift uses the default VPC
- The Glue job script is in s3://<raw bucket>/scripts/
- Raw files are in one folder per table under data/