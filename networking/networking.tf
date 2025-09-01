# Data sources for existing VPC/networking
data "aws_vpc" "main" {
  filter {
    name   = "tag:Name"
    values = ["out-vpc"]
  }
}

data "aws_subnets" "private" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.main.id]
  }
  filter {
    name   = "tag:Name"
    values = ["*public*"]
  }
}

resource "aws_security_group" "dms_sg" {
  name        = "${var.dms_name}-sg"
  description = "Custom SG for ${var.dms_name} DMS"
  vpc_id      = data.aws_vpc.main.id
  egress {
    from_port   = 1433
    to_port     = 1433
    protocol    = "tcp"
    cidr_blocks = var.allowed_cidrs # ( Allow CIDR of RDS subnet, and CIDR/IP for Azure Database )
    description = "DMS Instance"
  }
  tags = merge(var.tags, { Name = "${var.dms_name}-sg" })
}
