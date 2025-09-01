resource "aws_dms_replication_subnet_group" "dms_sg" {
  replication_subnet_group_description = "Subnet group for DMS replication Instance"
  replication_subnet_group_id          = var.dms_subnet_group
  subnet_ids                           = var.subnet_ids
  tags                                 = merge(var.tags, { Name = "${var.dms_subnet_group}" })
}
