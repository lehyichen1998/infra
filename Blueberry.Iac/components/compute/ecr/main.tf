resource "aws_ecr_repository" "repository" {
  name                 = "${var.project_name}-ecr"
  image_tag_mutability = "MUTABLE"
  force_delete         = true
  region               = var.region
}

resource "aws_ecr_lifecycle_policy" "lifecycle_policy" {
  repository = aws_ecr_repository.repository.name
  policy     = var.lifecycle_policy
  region     = var.region
}
