variable "vpc_id" {
  description = "VPC ID where the EC2 security group will be created"
  type        = string
}

variable "ami_id" {
  description = "AMI ID for the EC2 instance"
  type        = string

}
variable "instance_type" {
  description = "Type of EC2 instance"
  type        = string
  default     = "t3.micro"
}


variable "subnet_id" {
  description = "Subnet ID from the default VPC to launch the instance in"
  type        = string
}

variable "project_name" {
  description = "Project name used for tagging and naming resources"
  type        = string
}
variable "environment" {
  description = "Environment name"
  type        = string
  default     = "staging"

}
 