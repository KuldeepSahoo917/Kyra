
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket       = "kyra-terraform-state-001800893431-ap-south-1"
    key          = "kyra/eks/terraform.tfstate"
    region       = "ap-south-1"
    profile      = "kyra-terraform"
    encrypt      = true
    use_lockfile = true
  }
}

provider "aws" {
  region = var.region
  profile = "kyra-terraform"
}

