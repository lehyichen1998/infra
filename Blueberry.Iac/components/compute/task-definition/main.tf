module "ecs_task_role" {
  source                         = "../../security/ecs-iam"
  project_name                   = var.project_name
  ecs_task_execution_role_policy = var.ecs_task_execution_role_policy
}

module "ecr_repository" {
  source       = "../ecr"
  project_name = var.project_name
}

resource "null_resource" "dummy_image" {
  depends_on = [module.ecr_repository]

  provisioner "local-exec" {
    command = <<EOT
      IMAGE_TAG="latest"
      REPOSITORY_URL="${module.ecr_repository.registry.repository_url}"

      # Check if the image exists in ECR
      EXISTS=$(aws ecr describe-images \
        --repository-name "${module.ecr_repository.registry.name}" \
        --image-ids imageTag="$IMAGE_TAG" \
        --query 'imageDetails[0]' \
        --output text 2>/dev/null)

      if [ "$EXISTS" = "None" ] || [ -z "$EXISTS" ]; then
        echo "No image found. Pushing a fake image..."

        # Create a temporary Dockerfile
        DOCKERFILE="Dockerfile.tmp"
        echo "FROM alpine:latest" > "$DOCKERFILE"
        echo "LABEL fake_image=true" >> "$DOCKERFILE"
        echo "RUN echo 'This is a fake image with content'" >> "$DOCKERFILE"
        echo "CMD [\"tail\", \"-f\", \"/dev/null\"]" >> "$DOCKERFILE"

        # Build and push the dummy image
        docker build -t "$REPOSITORY_URL:$IMAGE_TAG" -f "$DOCKERFILE" .
        aws ecr get-login-password --region "${var.aws_region}" | docker login --username AWS --password-stdin "$REPOSITORY_URL"
        docker push "$REPOSITORY_URL:$IMAGE_TAG"

        # Clean up
        rm -f "$DOCKERFILE"
      else
        echo "Image already exists in ECR. Skipping fake image push."
      fi
    EOT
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
  environment = concat([
    for k, v in var.environment : {
      name  = k
      value = v
    }
  ],
  [
    {
      name  = "DD_ENV"
      value = var.datadog_environment
    },
    { 
      name = "DD_LOGS_INJECTION", 
      value = "true" 
    },
  ])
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
  container_definitions = var.disable_datadog ? jsonencode(
    [
      {
        name : var.project_name
        image : module.ecr_repository.registry.repository_url,
        portMappings : [
          {
            containerPort = 80
            hostPort      = 80
            protocol      = "tcp"
          }
        ],
        secrets        = local.secrets,
        environment    = local.environment,
        essential      = true,
        mountPoints    = [],
        systemControls = [],
        volumesFrom    = [],
        logConfiguration : {
          "logDriver" : "awslogs",
          "options" : {
            "awslogs-group" : "/ecs/bb-identity",
            "awslogs-region" : "ap-southeast-2",
            "awslogs-stream-prefix" : "ecs"
          }

        }
      }
    ]
    ) : jsonencode(
    [
      {
        name : var.project_name
        image : module.ecr_repository.registry.repository_url,
        portMappings : [
          {
            containerPort = 80
            hostPort      = 80
            protocol      = "tcp"
          }
        ],
        secrets        = local.secrets,
        environment    = local.environment,
        essential      = true,
        mountPoints    = [],
        systemControls = [],
        volumesFrom    = [],
        logConfiguration : {
          logDriver : "awsfirelens",
          options : {
            provider : "ecs",
            dd_service : var.project_name,
            Host : "http-intake.logs.datadoghq.com",
            TLS : "On",
            dd_source : var.datadog_source,
            Name : "datadog"
          },
          "secretOptions" : [
            {
              name : "apikey",
              valueFrom : var.datadog_api_secret_name
            }
          ]
        },
      },
      {
        name : "datadog-agent",
        image : "public.ecr.aws/datadog/agent:latest",
        environment : [
          { name : "DD_SERVICE", value : var.project_name },
          { name : "DD_ENV", value : var.datadog_environment },
          { name: "DD_TAGS", value: "env:${var.datadog_environment}"},
          { name : "DD_APM_ENABLED", value : "true" },
          { name : "DD_LOGS_ENABLED", value : "true" },
          { name : "DD_RUNTIME_METRICS_ENABLED", value : "true" },
          { name : "ECS_FARGATE", value : "true" }
        ],
        secrets : [
          {
            name : "DD_API_KEY",
            valueFrom : var.datadog_api_secret_name
          }
        ],
        healthCheck : {
          command : [
            "CMD-SHELL",
            "/probe.sh"
          ],
          interval : 30,
          timeout : 5,
          retries : 3,
          startPeriod : 60
        },
        essential : true,
        mountPoints : [],
        portMappings : [],
        systemControls : [],
        volumesFrom : []
      },
      {
        image : "public.ecr.aws/aws-observability/aws-for-fluent-bit:stable",
        name : "log_router",
        firelensConfiguration : {
          type : "fluentbit",
          options : {
            "enable-ecs-log-metadata" : "true",
            "config-file-type" : "file",
            "config-file-value" : "/fluent-bit/configs/parse-json.conf"
          }
        }
        environment : []
        essential : true
        mountPoints : []
        portMappings : []
        systemControls : []
        user : "0"
        volumesFrom : []
      }
    ]
  )
}
