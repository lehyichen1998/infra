resource "aws_db_parameter_group" "db_parameter_group" {
  name        = "${var.project_name}-db-parameter-group"
  family      = "postgres16"
  description = var.parameter_group_description

  parameter {
    apply_method = "pending-reboot"
    name         = "rds.logical_replication"
    value        = var.replication_enabled
  }
}
