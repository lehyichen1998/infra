module "memorydb_redis"{
  source             = "../../components/compute/memorydb"
  redis_name         = var.redis_name
  redis_node_type     = var.redis_node_type
  security_group_ids = [aws_security_group.redis_memorydb_sg.id] 
  subnet_group_name =  aws_memorydb_subnet_group.memorydb_redis_subnet_group.name
  redis_user_name    = var.redis_user_name
}

resource "aws_security_group" "redis_memorydb_sg" {
  name   = "${var.redis_name}-sg"
  vpc_id = var.vpc_id

  tags = {
    Name = "${var.redis_name}-sg"
  }
  description = "Security group for MemoryDB Redis"
}

module "redis_memorydb_subnet_a" {
  source            = "../../components/network/subnet"
  vpc_id            = var.vpc_id
  subnet_name       = "${var.redis_name}-subnet"
  availability_zone = "ap-southeast-2a"
  cidr_block        = "${var.redis_memorydb_subnet_cidr_prefix}.${var.redis_memorydb_subnet_cidr_block_a}"
}

module "redis_memorydb_subnet_b" {
  source            = "../../components/network/subnet"
  vpc_id            = var.vpc_id
  subnet_name       = "${var.redis_name}-subnet"
  availability_zone = "ap-southeast-2b"
  cidr_block        = "${var.redis_memorydb_subnet_cidr_prefix}.${var.redis_memorydb_subnet_cidr_block_b}"
}

resource "aws_memorydb_subnet_group" "memorydb_redis_subnet_group" {
  name       = "${var.redis_name}-subnet-group"
  subnet_ids = [module.redis_memorydb_subnet_a.registry.id, module.redis_memorydb_subnet_b.registry.id]
}


module "redis_memorydb_secret" {
  source      = "../../components/security/secret"
  secret_name = var.secret_name
  secret_string = jsonencode({
    Host = module.memorydb_redis.registry.memorydb_redis_host
    Port = 6379
    Username = var.redis_user_name
    Password = module.memorydb_redis.registry.memorydb_redis_password
  })
}