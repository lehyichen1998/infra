
output "registry" {
  value = {
    redis_memorydb_sg_id  = aws_security_group.redis_memorydb_sg.id
  }
}
