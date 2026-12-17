/*
backend.tf
    Job: where Terraform keeps its state file.
    (The state file is Terraform's record of everything it has built.)
    It answers 3 questions:
        1. Where is the state file stored?
        2. How is it locked, so two people can't change things at the same time?
        3. Is it protected?

    Assumptions:
        . The S3 bucket and DynamoDB table already exist (not created here).
        . Backend blocks can't use variables, so the values are written here.
*/

terraform {
  backend "s3" {
    # 1. Where is the state file stored?
    bucket = "supply-orders-terraform-state"
    key    = "lakehouse/dev/terraform.tfstate"
    region = "us-west-2"

    # 2. How is it locked?
    #    DynamoDB locking is used because the brief asks for it.
    #    It is deprecated in newer Terraform (1.11+). For a new setup
    #    I would use S3 native locking instead: use_lockfile = true
    dynamodb_table = "supply-orders-terraform-locks"

    # 3. Is it protected?
    #    encrypt = true keeps the state file encrypted in S3.
    encrypt = true
  }
}