# Blueberry App Infrastructure Template

This template provisions the required AWS infrastructure components for deploying Blueberry App services that's not hosted in Route 53.

## Prerequisites

- This module is dependent on the state of the Blueberry network infrastructure (Blueberry.Network.Terraform)

## Components Created

### Compute & Containers

- 1x ECR Repository
- 1x ECS Task Definition
- 1x ECS Cluster
- 1x ECS Service

### Ingress

- 1x ALB HTTPS Listener
- 1x Listener Rule
- 1x Target Group

### Networking

- 1x Elastic IP
- 1x NAT Gateway
- 1x Route for NAT Gateway

### Security

- 1x IAM Policy
- 1x IAM Role

### Identity

- 1x Application Load Balancer
- 1x ACM Certificate
- 1x DNS record for TLS validation
- 1x CNAME record for app ALB

## Usage

```hcl
module "app-external" {
  source = "../../templates/app-external"
  network_infrastructure_bucket_name = ...
  vpc_name = ...
  project_name = ...
  output_key = ...
  ecs_memory = ...
  ecs_cpu = ...
  ecs_minimum_instances = ...
  domain = ...
  subdomain = ...
  health_check_path = ...
  secrets = ...
  environment = ...
  aws_region = ...
  datadog_api_secret_name = ...
  datadog_environment = ...
  alb_idle_timeout_seconds = ...
}
```
