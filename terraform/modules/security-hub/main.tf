resource "aws_securityhub_account" "main" {}

resource "aws_securityhub_standards_subscription" "foundational" {
  standards_arn = "arn:aws:securityhub:${data.aws_region.current.name}::standards/aws-foundational-security-best-practices/v/1.0.0"
  depends_on    = [aws_securityhub_account.main]
}

data "aws_region" "current" {}

# GuardDuty findings flow into Security Hub automatically once both are enabled.
resource "aws_guardduty_detector" "main" {
  enable = true
}

resource "aws_sns_topic" "critical_security_alerts" {
  name = "CriticalSecurityAlerts"
}

resource "aws_sns_topic_subscription" "email_alert" {
  topic_arn = aws_sns_topic.critical_security_alerts.arn
  protocol  = "email"
  endpoint  = var.notification_email
}

data "aws_iam_policy_document" "sns_eventbridge_publish" {
  statement {
    sid       = "AllowEventBridgePublish"
    effect    = "Allow"
    actions   = ["sns:Publish"]
    resources = [aws_sns_topic.critical_security_alerts.arn]

    principals {
      type        = "Service"
      identifiers = ["events.amazonaws.com"]
    }
  }
}

resource "aws_sns_topic_policy" "critical_security_alerts" {
  arn    = aws_sns_topic.critical_security_alerts.arn
  policy = data.aws_iam_policy_document.sns_eventbridge_publish.json
}

resource "aws_cloudwatch_event_rule" "securityhub_high_severity" {
  name        = "${var.project_name}-securityhub-high-severity"
  description = "Routes HIGH severity Security Hub findings to SNS"

  event_pattern = jsonencode({
    source        = ["aws.securityhub"]
    "detail-type" = ["Security Hub Findings - Imported"]
    detail = {
      findings = {
        Severity = {
          Label = ["HIGH"]
        }
      }
    }
  })
}

resource "aws_cloudwatch_event_target" "sns" {
  rule      = aws_cloudwatch_event_rule.securityhub_high_severity.name
  target_id = "send-to-sns"
  arn       = aws_sns_topic.critical_security_alerts.arn
}