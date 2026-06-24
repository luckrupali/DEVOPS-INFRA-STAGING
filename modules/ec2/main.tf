resource "aws_security_group" "ec2" {
  name_prefix = "${var.project_name}-${var.environment}-ec2-"
  description = "Security group for EC2 instance"
  vpc_id      = var.vpc_id

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTPS"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "${var.project_name}-${var.environment}-ec2-sg"
    Environment = var.environment
  }
}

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
    subnet_id              = var.subnet_id
    key_name               = aws_key_pair.ec2_key.key_name
    vpc_security_group_ids = [aws_security_group.ec2.id]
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