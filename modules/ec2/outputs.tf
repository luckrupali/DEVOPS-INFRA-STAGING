output "instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.main.id
}
output "elastic_ip" {
  description = "ID of the EC2 instance"
  value       = aws_eip.main.public_ip

}
output "key_pair_name" {
  description = "Name of AWS key pair"
  value       = aws_key_pair.ec2_key.key_name

}