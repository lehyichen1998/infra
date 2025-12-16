data "aws_iam_policy_document" "assume_scheduler" {
  statement {
    actions = ["sts:AssumeRole"]
    principals {
      type        = "Service"
      identifiers = ["scheduler.amazonaws.com"]
    }
  }
}

data "aws_iam_policy_document" "scheduler_ecs_policy" {
  statement {
    effect = "Allow"
    actions = ["ecs:RunTask"]
    resources = [
      var.task_definition_arn,
      "${var.task_definition_arn}:*"
    ]
  }

  statement {
    effect = "Allow"
    actions = ["iam:PassRole"]
    resources = [
      var.task_execution_role_arn,
      var.task_role_arn
    ]
  }
} 