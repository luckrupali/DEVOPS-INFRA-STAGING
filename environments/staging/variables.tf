variable "aws_region" {
    description = "AWS region to deploy resources"
    type = string
    default = "ap-south-1"
}

variable "project_name" {
    description = "Project name used"
    type = string
    default = "devops-infra"
  
}
variable "environment" {
    description = "Environment name"
    type = string
    default = "staging"
    }

variable "ami_id" {
  description = "Ubuntu AMI ID for ap-south-1 (update when AMIs expire)"
  type        = string
}

variable "db_name" {
  description = "Name of the MySQL database to create"
  type        = string
}

variable "db_username" {
  description = "Master username for RDS"
  type        = string
  sensitive   = true
}

variable "db_password" {
  description = "Master password for RDS"
  type        = string
  sensitive   = true
}
