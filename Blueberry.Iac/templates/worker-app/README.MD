# Worker App Terraform Template

This template is designed to deploy a worker application on AWS ECS (Elastic Container Service) with the necessary infrastructure components. It's suitable for background processing tasks, batch jobs, or any application that doesn't require direct HTTP access.

## Components

The template creates the following AWS resources:

- ECS Cluster
- ECS Task Definition (supports both Linux and Windows containers)
- ECS Service
- NAT Gateway with Elastic IP
- Required networking components

## Prerequisites

- AWS account with appropriate permissions
- Terraform installed
- Network infrastructure already deployed (referenced via remote state)
- Docker image for your worker application

## Required Variables

```hcl
network_infrastructure_bucket_name = "your-network-state-bucket"
vpc_name                          = "your-vpc-name"
project_name                      = "your-project-name"
output_key                        = "your-network-output-key"
```

## Optional Variables

| Variable | Description | Default |
|----------|-------------|---------|
| ecs_memory | Memory allocation for ECS task | 4096 |
| ecs_cpu | CPU units for ECS task | 2048 |
| ecs_minimum_instances | Minimum number of ECS instances | 1 |
| is_windows | Use Windows container runtime | false |
| disable_datadog | Disable Datadog integration | false |
| aws_region | AWS region to deploy to | ap-southeast-2 |

## Features

- **Container Platform Support**: Supports both Linux and Windows containers
- **Networking**: Includes NAT Gateway for outbound internet access
- **Monitoring**: Optional Datadog integration
- **Security**: Configurable IAM roles and security groups
- **Scalability**: Configurable instance count and resource allocation

## Usage

1. Create a new directory for your worker application
2. Copy this template into your directory
3. Create a `terraform.tfvars` file with your configuration
4. Initialize Terraform:
   ```bash
   terraform init
   ```
5. Apply the configuration:
   ```bash
   terraform apply
   ```

## Outputs

The template provides the following outputs:

- Security Group ID

## Notes

- This template does not include a load balancer as it's designed for worker applications
- Make sure your network infrastructure is properly configured before using this template
- Consider your application's resource requirements when setting `ecs_memory` and `ecs_cpu`
- For Windows containers, set `is_windows = true`
