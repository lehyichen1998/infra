data "terraform_remote_state" "network_infrastructure" {
  backend = "s3"
  config = {
    bucket = var.network_infrastructure_bucket_name
    key    = "blueberry-network/blueberry-network-terraform.tfstate"
    region = "ap-southeast-2"
  }
}

data "aws_vpc" "vpc" {
  tags = {
    Name = var.vpc_name
  }
}

data "cloudflare_zone" "zone" {
  name = var.domain
}

data "aws_route53_zone" "zone" {
  name         = var.domain
  private_zone = true
}
