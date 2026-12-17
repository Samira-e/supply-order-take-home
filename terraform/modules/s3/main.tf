/*
modules/s3/main.tf
    Job: create one secure S3 bucket.
    Used for each layer: raw/staging/ curated/ athena results
        1. Bucket
        2. Versioning: keep old versions (mistakes can be undone)
        3. Encryption: every file encrypted at rest
        4. Bucket policy: only allow secure (HTTPS) access
    Note: AWS blocks public access on new buckets by default.
*/

# 1. Bucket
resource "aws_s3_bucket" "this" {
  bucket = var.bucket_name
}

# 2. Versioning
resource "aws_s3_bucket_versioning" "this" {
  bucket = aws_s3_bucket.this.id

  versioning_configuration {
    status = "Enabled"
  }
}

# 3. Encryption
resource "aws_s3_bucket_server_side_encryption_configuration" "this" {
  bucket = aws_s3_bucket.this.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

# 4. Bucket policy: deny any request that is not HTTPS
resource "aws_s3_bucket_policy" "this" {
  bucket = aws_s3_bucket.this.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Sid       = "AllowOnlyHTTPS"
      Effect    = "Deny"
      Principal = "*"
      Action    = "s3:*"
      Resource  = [aws_s3_bucket.this.arn, "${aws_s3_bucket.this.arn}/*"]
      Condition = { Bool = { "aws:SecureTransport" = "false" } }
    }]
  })
}