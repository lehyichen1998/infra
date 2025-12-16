# Blueberry Network Template

This template provisions the required AWS infrastructure components for setting up a generic network configuration for Blueberry services.

## Prerequisites

- Existing VPC

## Components Created

### Networking

- 2 subnets in ap-southeast-2a
- 1 subnet in ap-southeast-2b
- 1 route table
- 1 internet gateway route (route table x internet gateway)
- 1 nat route table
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
