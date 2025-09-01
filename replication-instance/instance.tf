resource "aws_dms_replication_instance" "dms_replication_instance" {
  replication_instance_id      = var.replication_instance_id
  replication_instance_class   = var.replication_instance_class
  allocated_storage            = 50
  vpc_security_group_ids       = var.vpc_security_group_ids
  replication_subnet_group_id  = var.replication_subnet_group_id
  publicly_accessible          = true
  multi_az                     = false
  apply_immediately            = true
  auto_minor_version_upgrade   = true
  preferred_maintenance_window = "sun:03:00-sun:04:00"
  tags                         = merge(var.tags, { Name = "${var.replication_instance_id}" })
}
