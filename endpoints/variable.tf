######## SOURCE ENDPOINT ########
variable "source_endpoint" {
  description = "The source endpoint for the connection"
  type        = string
}

variable "source_endpoint_id" {
  description = "The source endpoint ID for the connection"
  type        = string
}

variable "source_engine" {
  description = "The source database engine"
  type        = string
}

variable "source_port" {
  description = "The source database port"
  type        = number
}

variable "source_database_name" {
  description = "The source database name"
  type        = string
}

######## TARGET ENDPOINT ########

variable "target_endpoint" {
  description = "The target endpoint for the connection"
  type        = string
}

variable "target_endpoint_id" {
  description = "The target endpoint ID for the connection"
  type        = string
}

variable "target_engine" {
  description = "The target database engine"
  type        = string
}

variable "target_port" {
  description = "The target database port"
  type        = number
}

variable "target_database_name" {
  description = "The target database name"
  type        = string
}

variable "tags" {
  description = "Tags for the resource"
  type        = map(string)
}

######## SECRETS ########

variable "source_db_secret_name" {
  description = "Secret name of the AWS Secrets Manager secret containing source database credentials"
  type        = string
}

variable "target_db_secret_name" {
  description = "Secret name of the AWS Secrets Manager secret containing target database credentials"
  type        = string
}
