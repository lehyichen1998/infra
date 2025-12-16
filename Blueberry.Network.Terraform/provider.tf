terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.00"
    }
  }

  required_version = ">= 1.4.2"

  backend "s3" {
    key    = "blueberry-network/blueberry-network-terraform.tfstate"
    region = "ap-southeast-2"
  }
}

provider "aws" {
  region = "ap-southeast-2"
  default_tags {
    tags = {
      ManagedBy    = "Terraform"
      BusinessUnit = "Blueberry."
      Department   = "Technology"
    }
  }
}
