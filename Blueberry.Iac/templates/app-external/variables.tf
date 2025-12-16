variable "network_infrastructure_bucket_name" {
  description = "Bucket name containing the network infrastructure state"
  type        = string
}

variable "vpc_name" {
  description = "VPC name"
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

variable "domain" {
  description = "Domain"
  type        = string
}

variable "subdomain" {
  description = "Subdomain"
  type        = string
}

variable "health_check_path" {
  description = "Path for health check"
  type        = string
  default     = "/health"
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

variable "alb_idle_timeout_seconds" {
  description = "Time in seconds that the load balancer connection is allowed to be idle"
  type        = number
  default     = 60
}

variable "disable_datadog" {
  description = "Whether to disable Datadog"
  type        = bool
  default     = false
}

variable "use_alb_security_group" {
  description = "Whether to use the ALB security group"
  type        = bool
  default     = false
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

variable "datadog_source" {
  description = "Source for Datadog"
  type        = string
  default     = "csharp"
}

variable "cname_proxied" {
  description = "Whether the CNAME record should be proxied through Cloudflare"
  type        = bool
  default     = null
}
