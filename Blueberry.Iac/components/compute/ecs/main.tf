resource "aws_ecs_service" "ecs_service" {
  name                  = var.project_name
  cluster               = var.ecs_cluster_id
  launch_type           = "FARGATE"
  wait_for_steady_state = true
  task_definition       = var.ecs_task_definition_arn
  desired_count         = var.ecs_minimum_instances
  deployment_controller {
    type = "ECS"
  }

  deployment_minimum_healthy_percent = 50
  deployment_maximum_percent         = 200

  dynamic "load_balancer" {
    for_each = var.enable_load_balancer ? [1] : []
    content {
      target_group_arn = var.alb_target_group_arn
      container_port   = 80
      container_name   = var.project_name
    }
  }

  network_configuration {
    subnets         = var.ecs_subnet_ids
    security_groups = var.ecs_security_group_ids
  }
}
