variable "replication_task_id" {
  description = "Identifier for replication task"
  type        = string
}

variable "replication_instance_arn" {
  description = "ARN of the DMS replication Instance"
  type        = string
}

variable "source_endpoint_arn" {
  description = "ARN of the DMS source endpoint"
  type        = string
}

variable "target_endpoint_arn" {
  description = "ARN of the DMS target endpoint"
  type        = string
}

variable "create_cdc_task" {
  description = "Enable Full loading or Full Load with CDC"
  type        = bool
  # possible value are true/false
}

variable "dms_vpc_policy_attachment" {
  description = "DMS VPC policy attachment dependency"
  type        = any
}

variable "dms_cw_policy_attachment" {
  description = "DMS CloudWatch policy attachment dependency"
  type        = any
}

variable "dms_secrets_policy_attachment" {
  description = "DMS Secrets Manager policy attachment dependency"
  type        = any
}

variable "tags" {
  description = "Tags for the resource"
  type        = map(string)
}
