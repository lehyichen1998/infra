resource "aws_iam_role" "ecs_task_execution_role" {
  name               = "${var.project_name}-ecs-execution-role"
  assume_role_policy = data.aws_iam_policy_document.assume_ecs.json
}

resource "aws_iam_policy" "ecs_task_execution_policy" {
  name   = "${var.project_name}-ecs-task-execution-policy"
  policy = var.ecs_task_execution_role_policy
}

resource "aws_iam_role_policy_attachment" "ecs_task_execution_role_policy_attachment" {
  role       = aws_iam_role.ecs_task_execution_role.name
  policy_arn = aws_iam_policy.ecs_task_execution_policy.arn
}
