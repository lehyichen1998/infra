variable "project_name" {
  description = "Project name"
  type        = string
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
