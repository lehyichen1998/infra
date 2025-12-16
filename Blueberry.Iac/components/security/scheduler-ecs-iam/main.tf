resource "aws_iam_role" "scheduler_ecs_role" {
  name               = "${var.project_name}-scheduler-ecs-role"
  assume_role_policy = data.aws_iam_policy_document.assume_scheduler.json
}

resource "aws_iam_policy" "scheduler_ecs_policy" {
  name   = "${var.project_name}-scheduler-ecs-policy"
  policy = data.aws_iam_policy_document.scheduler_ecs_policy.json
}

resource "aws_iam_role_policy_attachment" "scheduler_ecs_policy_attachment" {
  role       = aws_iam_role.scheduler_ecs_role.name
  policy_arn = aws_iam_policy.scheduler_ecs_policy.arn
} 