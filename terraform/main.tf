terraform {
  required_version = ">= 1.5"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    # Zips the freshness Lambda (freshness.tf).
    archive = {
      source  = "hashicorp/archive"
      version = "~> 2.4"
    }
  }

  # Shared state bucket. Auth comes from the environment (AWS_PROFILE=mco locally,
  # OIDC role credentials in CI) — never hardcode a profile here.
  backend "s3" {
    bucket       = "mco-terraform-state"
    key          = "mco-snotel/terraform.tfstate"
    region       = "us-west-2"
    encrypt      = true
    use_lockfile = true
  }
}

provider "aws" {
  region  = var.aws_region
  profile = var.aws_profile

  # Cost tags (mco-aws asset catalog). common_tags is unchanged.
  default_tags {
    tags = {
      Stack     = "mco-snotel"
      IndexCode = var.index_code
    }
  }
}
