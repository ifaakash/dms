variable "replication_instance_id" {
  description = "Identifier for replication Instance"
  type        = string
}

variable "replication_instance_class" {
  description = "Class for Replication Instance"
  type        = string
}

variable "replication_subnet_group_id" {
  description = "Subnet Group ID for Replication Instance"
  type        = string
}

variable "vpc_security_group_ids" {
  description = "Security Group ID of VPC being used in DMS subnet group"
  type        = list(string)
}

variable "tags" {
  description = "Tags for the resource"
  type        = map(string)
}
