output "subnet_ids" {
  value = data.aws_subnets.private.ids
}

output "dms_sg_id" {
  value = aws_security_group.dms_sg.id
}
