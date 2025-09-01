provider "aws" {
  region = "us-east-2"
  profile= "tgw"
}

module "iam" {
  source = "./iam"
  database_creds_secrets = [
    module.endpoints.source_credentials_secret_arn,
    module.endpoints.target_credentials_secret_arn
  ]
}

module "networking" {
  source        = "./networking"
  dms_name      = var.dms_name
  allowed_cidrs = var.allowed_cidrs
  tags          = var.tags
}

module "dms_subnet_group" {
  source           = "./subnet-group"
  subnet_ids       = module.networking.subnet_ids
  dms_subnet_group = var.dms_subnet_group
  tags             = var.tags
}

module "endpoints" {
  source                = "./endpoints"
  source_database_name  = var.source_database_name
  source_engine         = var.source_engine
  source_port           = var.source_port
  source_endpoint       = var.source_endpoint
  source_endpoint_id    = var.source_endpoint_id
  source_db_secret_name = var.source_db_secret_name
  target_db_secret_name = var.target_db_secret_name
  target_database_name  = var.target_database_name
  target_endpoint       = var.target_endpoint
  target_endpoint_id    = var.target_endpoint_id
  target_engine         = var.target_engine
  target_port           = var.target_port
  tags                  = var.tags
}

module "dms_replication_instance" {
  source                      = "./replication-instance"
  replication_subnet_group_id = module.dms_subnet_group.replication_subnet_group_id
  vpc_security_group_ids      = [module.networking.dms_sg_id]
  replication_instance_class  = var.replication_instance_class
  replication_instance_id     = var.replication_instance_id
  tags                        = var.tags
}

module "dms_replication_task" {
  source                        = "./replication-task"
  create_cdc_task               = true
  replication_instance_arn      = module.dms_replication_instance.replication_instance_arn
  source_endpoint_arn           = module.endpoints.source_endpoint_arn
  target_endpoint_arn           = module.endpoints.target_endpoint_arn
  dms_cw_policy_attachment      = module.iam.dms_cw_policy_attachment
  dms_vpc_policy_attachment     = module.iam.dms_vpc_policy_attachment
  dms_secrets_policy_attachment = module.iam.dms_secrets_policy_attachment
  replication_task_id           = var.replication_task_id
  tags                          = var.tags
}
