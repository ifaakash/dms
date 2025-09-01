# /services/dms/iam/outputs.tf
output "dms_vpc_role_arn" {
  description = "ARN of the DMS VPC role"
  value       = aws_iam_role.dms_vpc_role.arn
}

output "dms_cw_role_arn" {
  description = "ARN of the DMS CloudWatch role"
  value       = aws_iam_role.dms_cw_role.arn
}

output "dms_vpc_policy_attachment" {
  description = "DMS VPC policy attachment"
  value       = aws_iam_role_policy_attachment.dms_vpc_attach
}

output "dms_cw_policy_attachment" {
  description = "DMS CloudWatch policy attachment"
  value       = aws_iam_role_policy_attachment.dms_cw_attach
}

output "dms_secrets_policy_attachment" {
  description = "DMS Secrets Manager policy attachment"
  value       = aws_iam_role_policy_attachment.dms_secrets_attach
}

output "dms_secrets_policy_arn" {
  description = "ARN of the DMS Secrets Manager policy"
  value       = aws_iam_policy.dms_secrets_policy.arn
}
