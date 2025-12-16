module "ecs_task_role" {
  source       = "../../security/ecs-iam"
  project_name = var.project_name
}

module "ecr_repository" {
  source       = "../ecr"
  project_name = var.project_name
}

resource "aws_cloudwatch_log_group" "log_group" {
  name = "/ecs/${var.project_name}"
}

resource "null_resource" "dummy_image" {
  depends_on = [module.ecr_repository]

  provisioner "local-exec" {
    command = <<EOT
      $IMAGE_TAG = "latest"
      $REPOSITORY_URL = "${module.ecr_repository.registry.repository_url}"

      # Check if the image exists in ECR
      $EXISTS = aws ecr describe-images `
        --repository-name "${module.ecr_repository.registry.name}" `
        --image-ids imageTag=$IMAGE_TAG `
        --query 'imageDetails[0]' `
        --output text 2>$null

      if ($EXISTS -eq "None" -or [string]::IsNullOrEmpty($EXISTS)) {
        Write-Host "No image found. Pushing a fake image..."

        $DOCKERFILE = "Dockerfile.tmp"
        "FROM alpine:latest" | Out-File -FilePath $DOCKERFILE -Force
        "LABEL fake_image=true" | Out-File -FilePath $DOCKERFILE -Append
        "RUN echo 'This is a fake image with content'" | Out-File -FilePath $DOCKERFILE -Append
        'CMD ["tail", "-f", "/dev/null"]' | Out-File -FilePath $DOCKERFILE -Append

        # Build and push the dummy image
        docker build -t "$REPOSITORY_URL`:$IMAGE_TAG" -f "$DOCKERFILE" .
        aws ecr get-login-password --region "${var.aws_region}" | docker login --username AWS --password-stdin "$REPOSITORY_URL"
        docker push "$REPOSITORY_URL`:$IMAGE_TAG"

        # Clean up
        Remove-Item -Path $DOCKERFILE -Force
      } else {
        Write-Host "Image already exists in ECR. Skipping fake image push."
      }
    EOT

    interpreter = ["pwsh", "-Command"]
  }
}

locals {
  secrets = [
    for k, v in var.secrets : {
      name      = k
      valueFrom = v
    }
  ]
}

locals {
  environment = [
    for k, v in var.environment : {
      name  = k
      value = v
    }
  ]
}

resource "aws_ecs_task_definition" "task_definition" {
  depends_on               = [module.ecr_repository, null_resource.dummy_image]
  family                   = "${var.project_name}-template"
  memory                   = var.ecs_memory
  cpu                      = var.ecs_cpu
  requires_compatibilities = ["FARGATE"]
  task_role_arn            = module.ecs_task_role.registry.arn
  execution_role_arn       = module.ecs_task_role.registry.arn
  network_mode             = "awsvpc"
  container_definitions = jsonencode(
    [
      {
        name : var.project_name
        image : module.ecr_repository.registry.repository_url,
        portMappings : [
          {
            containerPort = 80
          }
        ],
        secrets     = local.secrets,
        environment = local.environment,
        essential   = true,
        logConfiguration : {
          logDriver : "awslogs",
          options : {
            awslogs-group : "/ecs/${var.project_name}",
            mode : "non-blocking",
            awslogs-create-group : "true",
            max-buffer-size : "25m",
            awslogs-region : "ap-southeast-2",
            awslogs-stream-prefix : "ecs"
          },
          "secretOptions" : []
        },
      },
    ]
  )

  runtime_platform {
    operating_system_family = "WINDOWS_SERVER_2022_CORE"
    cpu_architecture        = "X86_64"
  }
}
