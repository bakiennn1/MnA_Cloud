provider "aws" {
  region                      = var.region
  access_key                  = "acc.key"
  secret_key                  = "acc.key"
  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true
  s3_use_path_style           = true

  endpoints {
    ec2        = var.endpoint
    elbv2      = var.endpoint
    iam        = var.endpoint
    cloudwatch = var.endpoint
    logs       = var.endpoint
  }
}

