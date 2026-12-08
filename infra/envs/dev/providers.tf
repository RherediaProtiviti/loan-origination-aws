terraform {
  required_version = ">= 1.10"
  required_providers {
    aws = { source = "hashicorp/aws", version = "~> 6.0" }
  }
}

provider "aws" {
  region  = "us-east-2"
  profile = "lab-tf"
  default_tags {
    tags = {
      Project     = "loan-origination"
      Environment = "dev"
      Owner       = "renzo"
      CostCenter  = "portfolio"
      ManagedBy   = "terraform"
    }
  }
}

data "aws_caller_identity" "current" {}
data "aws_region" "current" {}
data "aws_availability_zones" "available" { state = "available" }