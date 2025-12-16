variable "network_infrastructure_bucket_name" {
  description = "Bucket name containing the network infrastructure state"
  type        = string
}

variable "project_name" {
  description = "Project name that will be used to label all of the objects that will be created"
  type        = string
}

variable "output_key" {
  description = "Key for retrieving network remote state values"
  type        = string
}

variable "ecs_memory" {
  description = "ECS Memory"
  type        = number
  default     = 4096
}

variable "ecs_cpu" {
  description = "ECS CPU"
  type        = number
  default     = 2048
}

variable "ecs_minimum_instances" {
  description = "Minimum desired ecs instances"
  type        = number
  default     = 1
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
  default     = "ap-southeast-2"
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

variable "is_windows" {
  description = "Whether to use Windows runtime platform"
  type        = bool
  default     = false
}

variable "disable_datadog" {
  description = "Whether to disable Datadog"
  type        = bool
  default     = false
}

variable "ecs_task_execution_role_policy" {
  description = "ECS task execution role policy"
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