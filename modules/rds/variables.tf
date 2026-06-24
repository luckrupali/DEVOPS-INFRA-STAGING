variable "db_name" {
  description = "Name of the database to create"
  type        = string
}

variable "db_username" {
  description = "Master username fro the RDS instance"
  type        = string
  sensitive   = true

}
variable "db_password" {
  description = "MAster password for RDS instance"
  type        = string
  sensitive   = true
}

variable "vpc_id" {
  description = "The ID of the VPC where the RDS instance will be deployed"
  type        = string
}
variable "ec2_security_group_id" {
  description = "Security group ID of the EC2 instance allowed to connect to RDS"
  type        = string
}
variable "instance_class" {
  description = "RDS instance class (db.t3.micro is free tier eligible)"
  type        = string
  default     = "db.t3.micro"
}

variable "project_name" {
  description = "Project name used for tagging and naming resources"
  type        = string
}

variable "environment" {
  description = "Environment name (e.g. staging, production)"
  type        = string
  default     = "staging"
}