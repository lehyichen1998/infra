resource "aws_cloudwatch_event_bus_policy" "event_bus_policy" {
  policy         = data.aws_iam_policy_document.event_bus_policy_document.json
  event_bus_name = var.event_bus_name
}

resource "aws_iam_role" "event_api_invoke_role" {
  name               = "${var.event_bus_name}-event-api-invoke-role"
  assume_role_policy = data.aws_iam_policy_document.assume_events.json
}

resource "aws_iam_policy" "event_api_invoke_policy" {
  name   = "${var.event_bus_name}-event-api-invoke-policy"
  policy = <<EOF
{
  "Version": "2012-10-17",
  "Statement": [
      {
          "Effect": "Allow",
          "Action": [
              "events:InvokeApiDestination"
          ],
          "Resource": [
              "*"
          ]
      }
  ]
}
EOF
}

resource "aws_iam_role_policy_attachment" "event_api_invoke_role_policy_attachment" {
  role       = aws_iam_role.event_api_invoke_role.name
  policy_arn = aws_iam_policy.event_api_invoke_policy.arn
}
