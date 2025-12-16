terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.00"
    }

    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "4.48.0"
      # using specific version since 4.49.0 has some issues https://github.com/cloudflare/terraform-provider-cloudflare/issues/4818
    }
  }

  required_version = ">= 1.4.2"
}
