data "aws_vpc" "default" {
  default = true
}

data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

module "ec2" {
  source = "../../modules/ec2"

  vpc_id       = data.aws_vpc.default.id
  ami_id       = var.ami_id
  subnet_id    = data.aws_subnets.default.ids[0]
  project_name = var.project_name
  environment  = var.environment
}

module "rds" {
  source = "../../modules/rds"

  vpc_id                = data.aws_vpc.default.id
  ec2_security_group_id = module.ec2.security_group_id
  db_name               = var.db_name
  db_username           = var.db_username
  db_password           = var.db_password
  project_name          = var.project_name
  environment           = var.environment
}