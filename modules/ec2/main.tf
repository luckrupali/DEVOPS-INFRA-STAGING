resource "tls_private_key" "ec2_key" {
    algorithm = "RSA"
    rsa_bits = 4096
  
}
resource "local_file" "pem_key" {
     content = tls_private_key.ec2_key.private_key_pem
     filename = "${path.module}/../../${var.project_name}-${var.environment}.pem"
    file_permission = "0400"
}

resource "aws_key_pair" "ec2_key" {
    key_name = "${var.project_name}-${var.environment}-key"
    public_key = tls_private_key.ec2_key.public_key_openssh

    tags = {
        Name = "${var.project_name}-${var.environment}-key"
        Environment = var.environment
        }
}
resource "aws_instance" "main" {
    ami = var.ami_id
    instance_type = var.instance_type
    subnet_id = var.subnet_id
    key_name = aws_key_pair.ec2_key.key_name
    associate_public_ip_address = false

    user_data = <<-EOF
                #!/bin/bash
                apt-get update -y
                apt-get install -y nginx git curl
                curl -fsSL https://deb.nodesource.com/setup_20.x | bash -
                apt-get install -y nodejs
                npm install -g pm2
                pm2 startup systemd -u ubuntu --hp /home/ubuntu
                systemctl start nginx
                systemctl enable nginx
            EOF

            tags = {
                Name = "${var.project_name}-${var.environment}-ec2"
                Environment = var.environment
            }  

  
}
resource "aws_eip" "main" {
    domain = "vpc"
    
    tags = {
        Name = "${var.project_name}-${var.environment}-eip"
        Environment = var.environment
    }

}
resource "aws_eip_association" "main" {
    instance_id = aws_instance.main.id
    allocation_id = aws_eip.main.id
}