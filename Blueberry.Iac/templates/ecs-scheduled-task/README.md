# ECS Scheduled Task Infrastructure Template

This template provisions the required AWS infrastructure components for creating scheduled ECS tasks using EventBridge Scheduler.

## Components Created

### Security
- 1x IAM Role for EventBridge Scheduler
- 1x IAM Policy for ECS task execution

### Orchestration
- 1x EventBridge Schedule for ECS task execution

### Monitoring (Optional)
- 1x CloudWatch Alarm for schedule failures

## Usage

```hcl
module "scheduled_snapshot" {
  source = "../../templates/ecs-scheduled-task"
  
  project_name            = "treasury"
  schedule_name           = "daily-balance-snapshot"
  ecs_cluster_arn         = aws_ecs_cluster.main.arn
  task_definition_arn     = module.task_definition.registry.arn
  task_execution_role_arn = module.ecs_task_role.registry.execution_arn
  task_role_arn           = module.ecs_task_role.registry.arn
  
  # Schedule expression (cron format)
  schedule_expression = "cron(0 6 * * ? *)"  # Daily at 6 AM UTC
  schedule_state      = "ENABLED"
  
  # Network configuration
  subnet_ids         = module.network.private_subnet_ids
  security_group_ids = [module.security_group.ecs_tasks_sg_id]
  assign_public_ip   = false
  
  # Retry configuration
  maximum_retry_attempts       = 2
  maximum_event_age_in_seconds = 3600
  
  # CloudWatch Alarm configuration (optional)
  enable_failure_alarm      = true
  alarm_actions            = [aws_sns_topic.alerts.arn]
  alarm_evaluation_periods = 1    # Alarm immediately on failure
  alarm_period_seconds     = 300  # Check every 5 minutes
}
```

## CloudWatch Alarm Configuration

The template can optionally create a CloudWatch alarm that triggers when the scheduled task fails:

### Alarm Settings:
- **`enable_failure_alarm`**: Enable/disable the alarm (default: `false`)
- **`alarm_actions`**: List of SNS topic ARNs to notify (default: `[]`)
- **`alarm_evaluation_periods`**: Consecutive periods to breach before alarming (default: `1`)
- **`alarm_period_seconds`**: Period length in seconds (default: `300` = 5 minutes)

### Common Configurations:
```hcl
# Immediate alerting (daily jobs)
alarm_evaluation_periods = 1

# Reduce false alarms (frequent jobs)
alarm_evaluation_periods = 2
alarm_period_seconds     = 600  # 10 minutes
```

## Important Notes

### ❌ Container Overrides Not Supported
**EventBridge Scheduler does not support container overrides via Terraform.** This includes commands, environment variables, secrets, and resource adjustments at runtime.

All configuration must be defined in your ECS task definition:

```hcl
# ✅ CORRECT - Configure everything in your ECS task definition
resource "aws_ecs_task_definition" "database_operations" {
  family = "my-app-database-tasks"
  
  container_definitions = jsonencode([{
    name = "postgres-client"
    image = "postgres:15-alpine"
    command = ["psql", "-h", "$DB_HOST", "-U", "$DB_USER", "-d", "$DB_NAME", "-c", "CALL snapshot_daily_balances();"]
    environment = [
      {"name": "TASK_TYPE", "value": "DATABASE_OPERATIONS"},
      {"name": "LOG_LEVEL", "value": "info"}
    ]
    secrets = [
      {"name": "DB_HOST", "valueFrom": "arn:aws:secretsmanager:..."},
      {"name": "DB_USER", "valueFrom": "arn:aws:secretsmanager:..."},
      {"name": "DB_PASSWORD", "valueFrom": "arn:aws:secretsmanager:..."}
    ]
    essential = true
  }])
}
```

### Alternative Solutions
If you need runtime flexibility, consider:
1. **Multiple Task Definitions**: Create separate task definitions for different job types
2. **Smart Container Logic**: Make your container determine its behavior from environment variables
3. **CloudWatch Events (Legacy)**: Use the older CloudWatch Events service which supports container overrides

## Variables

See `variables.tf` for all available configuration options.

## Outputs

- `schedule_name` - Name of the created schedule
- `schedule_arn` - ARN of the created schedule
- `scheduler_role_arn` - ARN of the scheduler IAM role
- `alarm_name` - Name of the CloudWatch alarm (if enabled)
- `alarm_arn` - ARN of the CloudWatch alarm (if enabled)