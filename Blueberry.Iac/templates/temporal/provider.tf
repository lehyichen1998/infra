terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0.0"
    }
    temporalcloud = {
      source  = "temporalio/temporalcloud"
      version = "0.7.1"
    }
    tls = {
      source  = "hashicorp/tls"
      version = ">= 2.0.0"
    }
    random = {
      source  = "hashicorp/random"
      version = ">= 3.7.0"
    }
  }
}

provider "temporalcloud" {
  allowed_account_id = "c8m6x"
}
