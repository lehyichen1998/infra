resource "aws_elasticache_serverless_cache" "elasticache_redis_serverless" {
  name = var.redis_name
  engine = "redis"
  major_engine_version  = var.engine_version
  security_group_ids = var.security_group_ids
  subnet_ids = var.subnet_ids
  user_group_id = aws_elasticache_user_group.elasticache_redis_serverless_user_group.user_group_id
}

resource "aws_elasticache_user" "elasticache_redis_serverless_user" {
  user_id     = var.redis_user_name
  user_name     = var.redis_user_name
  engine        = "REDIS"
  passwords     = [random_password.elasticache_redis_serverless_password.result]
  access_string = "on ~* &* +@all"
}

resource "aws_elasticache_user_group" "elasticache_redis_serverless_user_group" {
  engine         = "REDIS"
  user_group_id  = "${var.redis_name}-users"
  user_ids       = [
    aws_elasticache_user.elasticache_redis_serverless_user.user_id,
    data.aws_elasticache_user.default_user.user_id
  ]
}

resource "random_password" "elasticache_redis_serverless_password" {
    length           = 16
    special          = true
    override_special = "!@#$%^&*()_+"
}

