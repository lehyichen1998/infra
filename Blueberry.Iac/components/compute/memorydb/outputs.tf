output "registry" {
  value = {
    memorydb_redis_host = aws_memorydb_cluster.memorydb_redis.cluster_endpoint[0].address
    memorydb_redis_user    = aws_memorydb_user.memorydb_redis_user.user_name 
    memorydb_redis_password  = random_password.memorydb_redis_password.result
  }
}
