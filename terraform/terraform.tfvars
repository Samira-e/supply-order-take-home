/*
terraform.tfvars
    Job: the values for DEV environment (Current environment).
    For prod, a separate file (like: prod.tfvars) would hold prod values,
    so the same code builds every environment.

    Resource names follow: <project>-<environment>-<purpose>
    Example: supply-orders-dev-raw
*/

aws_region  = "us-west-2"
environment = "dev"
project     = "supply-orders"
owner       = "data-engineering"