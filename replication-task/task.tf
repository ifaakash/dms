resource "aws_dms_replication_task" "this" {
  replication_task_id      = var.replication_task_id
  migration_type           = var.create_cdc_task ? "full-load-and-cdc" : "full-load"
  replication_instance_arn = var.replication_instance_arn
  source_endpoint_arn      = var.source_endpoint_arn
  target_endpoint_arn      = var.target_endpoint_arn
  table_mappings           = file("${path.module}/table-mappings.json")

  replication_task_settings = jsonencode({
    TargetMetadata = {
      SupportLobs = true
    }
    FullLoadSettings = {
      TargetTablePrepMode = "DROP_AND_CREATE",
      MaxFullLoadSubTasks = 8
    }
    Logging = {
      EnableLogging = true
    }
  })
  depends_on = [
    var.dms_vpc_policy_attachment,
    var.dms_cw_policy_attachment,
    var.dms_secrets_policy_attachment
  ]
  tags = merge(var.tags, { Name = "${var.replication_task_id}" })
}
