############################ IAM ############################

variable "source_db_secret_name" {
  description = "Secret name of the AWS Secrets Manager secret containing source database credentials"
  type        = string
  default     = "azure-sql-database-creds"
}

variable "target_db_secret_name" {
  description = "Secret name of the AWS Secrets Manager secret containing target database credentials"
  type        = string
  default     = "out-rds-sql-server-creds"
}

############################ ENDPOINTS ############################

######## SOURCE ENDPOINT ########
variable "source_endpoint" {
  description = "The source endpoint for the connection"
  type        = string
  default     = "outcomes.database.windows.net"
}

variable "source_endpoint_id" {
  description = "The source endpoint ID for the connection"
  type        = string
  default     = "azure-sql-source-endpoint"
}

variable "source_engine" {
  description = "The source database engine"
  type        = string
  default     = "sqlserver"
}

variable "source_port" {
  description = "The source database port"
  type        = number
  default     = 1433
}

variable "source_database_name" {
  description = "The source database name"
  type        = string
  default     = "outcomes"
}

######## TARGET ENDPOINT ########

variable "target_endpoint" {
  description = "The target endpoint for the connection"
  type        = string
  default     = "out-sql-server.cbeacuw8uotb.us-east-2.rds.amazonaws.com"
}

variable "target_endpoint_id" {
  description = "The target endpoint ID for the connection"
  type        = string
  default     = "aws-sql-source-endpoint"
}

variable "target_engine" {
  description = "The target database engine"
  type        = string
  default     = "sqlserver"
}

variable "target_port" {
  description = "The target database port"
  type        = number
  default     = 1433
}

variable "target_database_name" {
  description = "The target database name"
  type        = string
  default     = "out-sql-server"
}

############################ REPLICATION INSTANCE ############################

variable "replication_instance_class" {
  description = "Class for Replication Instance"
  default     = "dms.t3.medium"
}

############################ REPLICATION TASK ############################

variable "replication_task_id" {
  description = "Identifier for replication task"
  default     = "out-smp-replication-task"
}

############################ DMS ############################

variable "dms_name" {
  description = "Name for DMS Instance"
  type        = string
  default     = "out-dms"
}

variable "allowed_cidrs" { # Check Azure SQL server configuration
  description = "Allow CIDR range for AWS DMS"
  default     = ["10.0.0.0/26", "10.0.0.0/16"]
}

variable "dms_subnet_group" {
  description = "Name of DMS Subnet Group"
  type        = string
  default     = "out-dms-subnet-group"
}


variable "replication_instance_id" {
  description = "Identifier for replication Instance"
  default     = "out-dms-replication-instance"
}


############################ DEFAULT TAGS ############################

variable "tags" {
  description = "Default tags for all dev smp related resources"
  type        = map(string)
  default = {
    "Environment" = "Development",
    "Project"     = "SMP"
  }
}
