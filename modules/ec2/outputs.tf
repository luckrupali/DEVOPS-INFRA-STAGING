output "instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.main.id
}

output "elastic_ip" {
  description = "Elastic IP address of the EC2 instance"
  value       = aws_eip.main.public_ip
}

output "key_pair_name" {
  description = "Name of the AWS key pair"
  value       = aws_key_pair.ec2_key.key_name
}

output "security_group_id" {
  description = "ID of the EC2 security group"
  value       = aws_security_group.ec2.id
}