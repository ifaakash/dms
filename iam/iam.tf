
# IAM role for DMS to assume trust policy
resource "aws_iam_role" "dms_vpc_role" {
  name               = "dms-vpc-role"
  assume_role_policy = data.aws_iam_policy_document.dms_assume.json
}

# Attach IAM policy for VPC management to DMS
resource "aws_iam_role_policy_attachment" "dms_vpc_attach" {
  role       = aws_iam_role.dms_vpc_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonDMSVPCManagementRole"
}

# IAM role for DMS to assume trust policy
resource "aws_iam_role" "dms_cw_role" {
  name               = "dms-cloudwatch-logs-role"
  assume_role_policy = data.aws_iam_policy_document.dms_assume.json
}

# Attach the Cloudwatch permission to DMS IAM role
resource "aws_iam_role_policy_attachment" "dms_cw_attach" {
  role       = aws_iam_role.dms_cw_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonDMSCloudWatchLogsRole"
}

# IAM policy for DMS to access Secrets Manager
data "aws_iam_policy_document" "dms_secrets_policy" {
  statement {
    effect = "Allow"
    actions = [
      "secretsmanager:GetSecretValue",
      "secretsmanager:DescribeSecret"
    ]
    resources = var.database_creds_secrets
  }
}

# Create custom IAM policy for Secrets Manager access
resource "aws_iam_policy" "dms_secrets_policy" {
  name        = "DMSSecretsManagerPolicy"
  description = "Policy to allow DMS to access Secrets Manager for database credentials"
  policy      = data.aws_iam_policy_document.dms_secrets_policy.json
}

# Attach Secrets Manager policy to DMS VPC role
resource "aws_iam_role_policy_attachment" "dms_secrets_attach" {
  role       = aws_iam_role.dms_vpc_role.name
  policy_arn = aws_iam_policy.dms_secrets_policy.arn
}

# Trust policy for DMS
data "aws_iam_policy_document" "dms_assume" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole"]
    principals {
      type        = "Service"
      identifiers = ["dms.amazonaws.com"]
    }
  }
}
