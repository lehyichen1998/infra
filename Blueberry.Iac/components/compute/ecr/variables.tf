variable "project_name" {
  description = "Project name"
  type        = string
}

variable "lifecycle_policy" {
  description = "Lifecycle policy"
  type        = string
  default     = <<EOF
  {
      "rules": [
          {
              "rulePriority": 1,
              "description": "Expire images older than 7 days",
              "selection": {
                  "tagStatus": "untagged",
                  "countType": "sinceImagePushed",
                  "countUnit": "days",
                  "countNumber": 7
              },
              "action": {
                  "type": "expire"
              }
          }
      ]
  }
  EOF
}

variable "region" {
  description = "The region to create the ECR in. Default is null, using the aws provider's region."
  type        = string
  default     = null
}
