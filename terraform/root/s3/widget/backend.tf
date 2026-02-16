terraform {
  backend "s3" {
    # S3 config
    bucket       = "terraform-state-files-aws-root"
    key          = "root/s3/widget/terraform.tfstate"
    region       = "eu-central-1"
    use_lockfile = true
    encrypt      = true
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.2.0"
    }
  }
}


provider "aws" {
  region = "eu-central-1"

  default_tags {
    tags = {
      ManagedBy = "terraform"
      Purpose   = "s3-widget"
      path      = "root/s3/widget"
    }
  }
}
