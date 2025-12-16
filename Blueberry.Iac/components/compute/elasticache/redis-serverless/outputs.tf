output "registry" {
  value = {
    write_endpoint_address = aws_elasticache_serverless_cache.elasticache_redis_serverless.endpoint[0].address
    write_endpoint_port    = aws_elasticache_serverless_cache.elasticache_redis_serverless.endpoint[0].port 
    password               = random_password.elasticache_redis_serverless_password.result
  }
}
