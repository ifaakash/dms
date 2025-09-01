output "source_endpoint_arn" {
  value = aws_dms_endpoint.source.endpoint_arn
}

output "target_endpoint_arn" {
  value = aws_dms_endpoint.target.endpoint_arn
}

output "source_credentials_secret_arn" {
  value = data.aws_secretsmanager_secret_version.source_credentials.arn
}

output "target_credentials_secret_arn" {
  value = data.aws_secretsmanager_secret_version.target_credentials.arn
}
