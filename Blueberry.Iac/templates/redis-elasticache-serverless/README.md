# Blueberry Elasticache Redis Serverless Template

This template provisions the required AWS infrastructure components for setting up an Elasticache Redis Serverless configuration for Blueberry services.

## Components Created

### Security

- 1 secret

### Networking

- 1 security group
- 2 subnets

## Usage

```hcl
module "elasticache_redis_serverless" {
  source = "../../templates/elasticache-redis-serverless"
  vpc_id = ...
  redis_name = ...
  engine_version = ...
  redis_serverless_subnet_cidr_prefix = ...
  redis_serverless_subnet_cidr_block_a = ...
  redis_serverless_subnet_cidr_block_b = ...
  redis_user_name = ...
  secret_name = ...
}
```
