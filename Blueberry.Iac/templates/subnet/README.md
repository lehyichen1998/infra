# Blueberry Subnet Template

This template provisions the required AWS infrastructure components for setting up a generic subnet configuration for Blueberry services in a specific availability zone.

## Prerequisites

- Existing VPC
- Existing Routing Table

## Components Created

### Networking

- 1 subnet in the given CIDR block
- 1 routing table association between the given routing table and the created subnet

## Usage

```hcl
module "subnet_zone_a" {
  source = "../../templates/subnet"
  vpc_id = ...
  route_table_name = ...
  availability_zone = ...
  cidr_block = ...
  subnet_name = ...
}
```
