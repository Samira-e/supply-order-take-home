/*
modules/cloudwatch/main.tf
    Job: watch the Glue job and send a notice when it fails.
        1. Log group: where the Glue job writes its logs (kept 30 days)
        2. SNS topic: where failure notices are sent
        3. Alarm: fires when the Glue job has failed tasks
*/

# -----------1.Log group-------
resource "aws_cloudwatch_log_group" "glue" {
  name              = "/aws-glue/jobs/${var.name_prefix}"
  retention_in_days = 30
}

# ----------2. SNS topic--------------------------------
resource "aws_sns_topic" "alerts" {
  name = "${var.name_prefix}-alerts"
}

# --------------------------3. Alarm----------------------------
resource "aws_cloudwatch_metric_alarm" "glue_job_failed" {
  alarm_name          = "${var.name_prefix}-glue-job-failed"
  namespace           = "Glue"
  metric_name         = "glue.driver.aggregate.numFailedTasks"
  statistic           = "Sum"
  period              = 300
  evaluation_periods  = 1
  comparison_operator = "GreaterThanThreshold"
  threshold           = 0
  alarm_actions       = [aws_sns_topic.alerts.arn]

  dimensions = {
    JobName  = var.glue_job_name
    JobRunId = "ALL"
    Type     = "count"
  }
}