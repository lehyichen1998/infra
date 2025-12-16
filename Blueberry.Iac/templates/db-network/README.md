# Blueberry DB Network Template

This template provisions the required AWS infrastructure components for setting up a db network configuration for Blueberry services.

## Prerequisites

- Existing VPC

## Components Created

### Networking

- 1 security group

## Usage

```hcl
module "network" {
  source = "../../templates/network"
  vpc_name = ...
  project_name = ...
  cidr_blocks = ...
}
```
