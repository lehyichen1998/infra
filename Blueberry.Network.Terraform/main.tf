module "prism_api_network" {
  source       = "../Blueberry.Iac/templates/network"
  vpc_name     = var.vpc_name
  project_name = var.prism_api_project_name
  cidr_blocks  = var.prism_api_cidr_blocks
}

module "prism_ui_network" {
  source       = "../Blueberry.Iac/templates/network"
  vpc_name     = var.vpc_name
  project_name = var.prism_ui_project_name
  cidr_blocks  = var.prism_ui_cidr_blocks
}

module "perks_ui_network" {
  source       = "../Blueberry.Iac/templates/network"
  vpc_name     = var.vpc_name
  project_name = var.perks_ui_project_name
  cidr_blocks  = var.perks_ui_cidr_blocks
}

module "onboarding_api_network" {
  source       = "../Blueberry.Iac/templates/network"
  vpc_name     = var.vpc_name
  project_name = var.onboarding_api_project_name
  cidr_blocks  = var.onboarding_api_cidr_blocks
}

module "onboarding_ui_network" {
  source       = "../Blueberry.Iac/templates/network"
  vpc_name     = var.vpc_name
  project_name = var.onboarding_ui_project_name
  cidr_blocks  = var.onboarding_ui_cidr_blocks
}

module "identity_network" {
  source                    = "../Blueberry.Iac/templates/network"
  vpc_name                  = var.vpc_name
  project_name              = var.identity_project_name
  cidr_blocks               = var.identity_cidr_blocks
  create_alb_security_group = true
}

module "dx_background_service_network" {
  count                     = var.environment != "staging" ? 1 : 0
  source                    = "../Blueberry.Iac/templates/network"
  vpc_name                  = var.vpc_name
  project_name              = var.dx_background_service_project_name
  cidr_blocks               = var.dx_background_service_cidr_blocks
  create_alb_security_group = false
}

module "partners_rtte_consumer_network" {
  source                    = "../Blueberry.Iac/templates/network"
  vpc_name                  = var.vpc_name
  project_name              = var.partners_rtte_consumer_project_name
  cidr_blocks               = var.partners_rtte_consumer_cidr_blocks
  create_alb_security_group = false
}

module "perks_rtte_consumer_network" {
  source                    = "../Blueberry.Iac/templates/network"
  vpc_name                  = var.vpc_name
  project_name              = var.perks_rtte_consumer_project_name
  cidr_blocks               = var.perks_rtte_consumer_cidr_blocks
  create_alb_security_group = false
}

module "prism_price_alert_network" {
  source                    = "../Blueberry.Iac/templates/network"
  vpc_name                  = var.vpc_name
  project_name              = var.prism_price_alert_project_name
  cidr_blocks               = var.prism_price_alert_cidr_blocks
  create_alb_security_group = false
}

module "payment_orchestration_api_network" {
  source                    = "../Blueberry.Iac/templates/network"
  vpc_name                  = var.vpc_name
  project_name              = var.payment_orchestration_api_project_name
  cidr_blocks               = var.payment_orchestration_api_cidr_blocks
  create_alb_security_group = false
}