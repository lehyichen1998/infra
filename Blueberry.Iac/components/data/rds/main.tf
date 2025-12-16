resource "aws_db_instance" "db" {
  allocated_storage      = var.allocated_storage
  identifier             = var.identifier
  max_allocated_storage  = var.max_allocated_storage
  engine                 = "postgres"
  engine_version         = var.engine_version
  instance_class         = var.size
  username               = var.user
  db_name                = var.name
  password               = random_password.db_password.result
  storage_type           = "gp3"
  vpc_security_group_ids = [var.security_group_id]
  deletion_protection    = true
  db_subnet_group_name   = var.subnet_group_name
  multi_az               = var.multi_az
  parameter_group_name   = var.parameter_group_name

  backup_retention_period = 7
  backup_window           = "00:30-01:00"

  tags = {
    "Name" = "${var.project_name}-db",
  }
}

resource "random_password" "db_password" {
  length           = 16
  special          = true
  override_special = "!#$%&*()-_=+[]{}<>:?"
}

module "secrets" {
  count       = var.secret_name != null ? 1 : 0
  source      = "../../security/secret"
  secret_name = var.secret_name
  secret_string = jsonencode({
    User     = var.user
    Password = random_password.db_password.result
    Host     = aws_db_instance.db.address
    Port     = aws_db_instance.db.port
    Db       = var.name
  })
}

module "doppler_db_secrets" {
  source        = "../../security/doppler-secret"
  project       = var.doppler_project_name
  config        = var.doppler_config
  name          = "DATABASE_URL"
  value         = "postgresql://${var.user}:${urlencode(random_password.db_password.result)}@${aws_db_instance.db.address}:${aws_db_instance.db.port}/${var.name}?schema=public"
  doppler_token = var.doppler_token
}
