terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.00"
    }

    auth0 = {
      source  = "auth0/auth0"
      version = "~> 1.13.1"
    }
  }

  required_version = ">= 1.4.2"
}
