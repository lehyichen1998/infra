module "elasticache_redis_serverless"{
  source             = "../../components/compute/elasticache/redis-serverless"
  redis_name         = var.redis_name
  engine_version     = var.engine_version
  security_group_ids = [aws_security_group.elasticache_redis_serverless_sg.id] 
  subnet_ids         = [module.elasticache_redis_serverless_subnet_a.registry.id, module.elasticache_redis_serverless_subnet_b.registry.id]
  redis_user_name    = var.redis_user_name
}

resource "aws_security_group" "elasticache_redis_serverless_sg" {
  name   = "${var.redis_name}-sg"
  vpc_id = var.vpc_id
  egress {
      from_port       = 0
      to_port         = 65535
      protocol        = "tcp"
      cidr_blocks     = ["0.0.0.0/0"]
  }
  
  tags = {
    Name = "${var.redis_name}-sg"
  }
  description = "Security group for Elasticache Redis Serverless"
}

module "elasticache_redis_serverless_subnet_a" {
  source            = "../../components/network/subnet"
  vpc_id            = var.vpc_id
  subnet_name       = "${var.redis_name}-subnet"
  availability_zone = "ap-southeast-2a"
  cidr_block        = "${var.redis_serverless_subnet_cidr_prefix}.${var.redis_serverless_subnet_cidr_block_a}"
}

module "elasticache_redis_serverless_subnet_b" {
  source            = "../../components/network/subnet"
  vpc_id            = var.vpc_id
  subnet_name       = "${var.redis_name}-subnet"
  availability_zone = "ap-southeast-2b"
  cidr_block        = "${var.redis_serverless_subnet_cidr_prefix}.${var.redis_serverless_subnet_cidr_block_b}"
}

module "elasticache_redis_serverless_secret" {
  source      = "../../components/security/secret"
  secret_name = var.secret_name
  secret_string = jsonencode({
    Host = module.elasticache_redis_serverless.registry.write_endpoint_address
    Port = 6379
    Username = var.redis_user_name
    Password = module.elasticache_redis_serverless.registry.password
  })
}