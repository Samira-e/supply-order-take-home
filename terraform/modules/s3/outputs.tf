/*
modules/s3/outputs.tf
    Job: what this module gives back to the rest of the platform.
    It answers 1 question:
        What do other modules need to know about this bucket?
            -> its name (Glue, Athena) and its Amazon Resource Name (IAM policies).
*/

output "bucket_name" {
  description = "Name of the bucket"
  value       = aws_s3_bucket.this.id
}

output "bucket_arn" {
  description = "ARN of the bucket, used in IAM policies"
  value       = aws_s3_bucket.this.arn
}