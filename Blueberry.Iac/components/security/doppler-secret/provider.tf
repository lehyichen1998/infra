terraform {
  required_providers {
    doppler = {
      source  = "DopplerHQ/doppler"
      version = ">= 1.0.0"
    }
  }

  required_version = ">= 1.4.2"
}

provider "doppler" {
  doppler_token = var.doppler_token
}
