variable "project_name" {
  description = "Project name"
  type        = string
}

variable "ecs_memory" {
  description = "ECS Memory"
  type        = number
}

variable "ecs_cpu" {
  description = "ECS CPU"
  type        = number
}

variable "secrets" {
  description = "The secrets to pass to the container"
  type        = map(string)
  default     = {}
}

variable "environment" {
  description = "The environment variables to pass to the container"
  type        = map(string)
  default     = {}
}

variable "aws_region" {
  description = "AWS region"
  type        = string
}

variable "datadog_api_secret_name" {
  description = "The secret name for Datadog API key"
  type        = string
  default     = null
}

variable "datadog_environment" {
  description = "Environment for Datadog"
  type        = string
  default     = null
}

variable "disable_datadog" {
  description = "Whether to disable Datadog"
  type        = bool
  default     = false
}

variable "datadog_source" {
  description = "Source for Datadog"
  type        = string
  default     = "csharp"
}

variable "ecs_task_execution_role_policy" {
  description = "ECS task execution role policy statements"
  type        = string
  default     = <<EOF
{
  "Version": "2012-10-17",
  "Statement": [  
    {
        "Effect": "Allow",
        "Action": [
            "ecr:GetDownloadUrlForLayer",
            "ecr:BatchGetImage",
            "ecr:BatchCheckLayerAvailability",
            "ecr:CreateRepository"
        ],
        "Resource": "*"
    },
    {
        "Effect": "Allow",
        "Action": [
            "ecr:GetAuthorizationToken"
        ],
        "Resource": "*"
    },
    {
        "Effect": "Allow",
        "Action": [
            "logs:CreateLogGroup",
            "logs:CreateLogStream",
            "logs:PutLogEvents"
        ],
        "Resource": "*"
    },
    {
      "Effect": "Allow",
        "Action": [
          "secretsmanager:*",
          "kms:Decrypt"
        ],
        "Resource": "*"
    }
  ]
}
EOF
}
