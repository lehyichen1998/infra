# Blueberry MemoryDB Redis Template

This template provisions the required AWS infrastructure components for setting up an MemoryDB Redis configuration for Blueberry services.

## Components Created

### Security

- 1 secret

### Networking

- 1 security group
- 2 subnets

## Usage

```hcl
module "redis_memorydb" {
  source = "../../templates/redis-memorydb"
  vpc_id = ...
  redis_name = ...
  redis_node_type = ...
  redis_memorydb_subnet_cidr_prefix = ...
  redis_memorydb_subnet_cidr_block_a = ...
  redis_memorydb_subnet_cidr_block_b = ...
  redis_user_name = ...
  secret_name = ...
}
```
