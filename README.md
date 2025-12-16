# Blueberry Infrastructure

This repository contains the infrastructure related resources for Blueberry.

## Blueberry.Iac

Holds all modules and templates for provisioning cloud resources.

### Components

Reusable Terraform modules organized by purpose:

- **compute/** - Compute configurations and components
- **data/** - Database-related resources (RDS, parameter groups)
- **identity/** - DNS and certificate management
- **ingress/** - Load balancer and routing configurations
- **network/** - Network infrastructure components
- **security/** - Authentication and authorization components (Auth0, IAM)

### Templates

Pre-configured templates for common Blueberry infrastructure patterns:

- **app/** - Application infrastructure setup
- **auth0/** - Auth0 identity provider configuration
- **db/** - Database infrastructure
- **db-network/** - Database networking setup
- **network/** - Base Blueberry app network configuration
- **subnet/** - Base subnet management for Blueberry app

Each template includes its own README.md with specific documentation and usage instructions. Refer to these for detailed information about:

- Required and optional variables
- Output resources
- Usage examples

## Blueberry.Network.Terraform

Dedicated Terraform project for managing network configurations for all Blueberry services in ap-southeast-2:

### Usage

1. Choose (or create) the appropriate template or component based on your infrastructure needs
2. Configure the required variables as specified in the respective `.tfvars` files
3. Deploy to apply the Terraform configuration

## Github Workflows

This repository includes reusable GitHub workflow templates that can be referenced by other projects.

To use these workflow templates in your project, reference the workflow template using:

```yaml
jobs:
  example:
    uses: "Blueberry-Markets/Blueberry-Infra/.github/workflows/EcsStandardDeploy.yaml@main"
```

## Best Practices

1. Always use templates when possible to ensure consistent infrastructure patterns
2. Review the component-specific documentation before usage
3. Follow the established naming conventions for resources
