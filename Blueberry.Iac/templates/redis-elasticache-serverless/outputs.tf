
output "registry" {
  value = {
    redis_serverless_sg_id  = aws_security_group.elasticache_redis_serverless_sg.id
    redis_serverless_host   = module.elasticache_redis_serverless.registry.write_endpoint_address
    redis_serverless_port   = 6379
  }
}
