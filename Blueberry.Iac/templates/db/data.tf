data "terraform_remote_state" "network_infrastructure" {
  backend = "s3"
  config = {
    bucket = var.network_infrastructure_bucket_name
    key    = "blueberry-network/blueberry-network-terraform.tfstate"
    region = "ap-southeast-2"
  }
}
