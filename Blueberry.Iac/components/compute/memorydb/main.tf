resource "aws_memorydb_cluster" "memorydb_redis" {
  name = var.redis_name
  node_type = var.redis_node_type
  acl_name = aws_memorydb_acl.memorydb_redis_acl.name
  num_shards = 2
  security_group_ids = var.security_group_ids
  subnet_group_name = var.subnet_group_name
  description = "MemoryDB Redis cluster for ${var.redis_name}"
}

resource "random_password" "memorydb_redis_password" {
    length           = 16
    special          = true
    override_special = "!@#$%^&*()_+"
}

resource "aws_memorydb_user" "memorydb_redis_user" {
  user_name     = var.redis_user_name
  access_string = "on ~* &* +@all"
  authentication_mode {
    type      = "password"
    passwords = [random_password.memorydb_redis_password.result]
  }
}

resource "aws_memorydb_acl" "memorydb_redis_acl" {
  name       = "${var.redis_name}-acl"
  user_names = [aws_memorydb_user.memorydb_redis_user.user_name]
}
