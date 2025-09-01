# Data source to retrieve source database credentials from Secrets Manager
data "aws_secretsmanager_secret_version" "source_credentials" {
  secret_id = var.source_db_secret_name
}

# Data source to retrieve target database credentials from Secrets Manager
data "aws_secretsmanager_secret_version" "target_credentials" {
  secret_id = var.target_db_secret_name
}

locals {
  source_credentials = jsondecode(data.aws_secretsmanager_secret_version.source_credentials.secret_string)
  target_credentials = jsondecode(data.aws_secretsmanager_secret_version.target_credentials.secret_string)
}

resource "aws_dms_endpoint" "source" {
  endpoint_id   = var.source_endpoint_id
  endpoint_type = "source"
  engine_name   = var.source_engine
  username      = local.source_credentials.username
  password      = local.source_credentials.password
  server_name   = var.source_endpoint
  port          = var.source_port
  database_name = var.source_database_name
  # ssl_mode      = "require"
  tags = merge(var.tags, { Name = "${var.source_endpoint_id}" })
}

resource "aws_dms_endpoint" "target" {
  endpoint_id   = var.target_endpoint_id
  endpoint_type = "target"
  engine_name   = var.target_engine
  username      = local.target_credentials.username
  password      = local.target_credentials.password

  server_name   = var.target_endpoint
  port          = var.target_port
  database_name = var.target_database_name
  # ssl_mode      = "require"
  tags = merge(var.tags, { Name = "${var.target_endpoint_id}" })
}
