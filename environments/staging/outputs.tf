output "elastic_ip" {
  description = "Public Elastic IP of the EC2 instance - use this to SSH and configure DNS"
  value       = module.ec2.elastic_ip
}

output "rds_endpoint" {
  description = "RDS connection endpoint - use this in your app's database config"
  value       = module.rds.db_endpoint
  sensitive   = true
}

output "key_pair_name" {
  description = "Name of the SSH key pair"
  value       = module.ec2.key_pair_name
}
