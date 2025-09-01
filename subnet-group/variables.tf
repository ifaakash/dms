variable "dms_subnet_group" {
  description = "Name of subnet group for DMS"
  type        = string
}

variable "subnet_ids" {
  description = "Subnet IDs for DMS subnet group"
  type        = list(string)
}


variable "tags" {
  description = "Tags for the resource"
  type        = map(string)
}
