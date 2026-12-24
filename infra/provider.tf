provider "aws" {
    region = var.region
    access_key = "acc.key"
    secret_key = "acc.key"
    skip_credentials_validation = true
    skip_metadata_api_check     = true
    skip_requesting_account_id  = true
    s3_use_path_style           = true

    endpoints {
        ec2 = "http://127.0.0.1:5000"
        elbv2 = "http://127.0.0.1:5000"
        elb = "http://127.0.0.1:5000"
        s3 = "http://127.0.0.1:5000"
        iam = "http://127.0.0.1:5000"
        sts = "http://127.0.0.1:5000"
        route53 = "http://127.0.0.1:5000"
        acm = "http://127.0.0.1:5000"
        rds = "http://127.0.0.1:5000"
        autoscaling = "http://127.0.0.1:5000"
        cloudwatch = "http://127.0.0.1:5000"
        logs = "http://127.0.0.1:5000"
        ssm = "http://127.0.0.1:5000"
        secretsmanager = "http://127.0.0.1:5000"
    }
}