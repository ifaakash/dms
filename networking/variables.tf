variable "dms_name" {
  description = "Name for DMS Instance"
  type        = string
}

variable "allowed_cidrs" {
  description = "Allow CIDR range for AWS DMS"
  type        = list(string)
}

variable "tags" {
  description = "Tags for the resource"
  type        = map(string)
}
