resource "aws_security_group" "rds" {
    name_prefix = "${var.project_name}-${var.environment}-rds-"
    description = "Allow MySQL access from EC2 only"
    vpc_id = var.vpc_id

    ingress {
        description = "MYSQL access from EC2 only"
        from_port = 3306
        to_port = 3306
        protocol = "tcp"
        security_groups = [var.ec2_security_group_id]

    }
    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
    tags = {
        Name = "${var.project_name}-${var.environment}-rds-sg"
        Project = var.project_name
        Environment = var.environment
    }

}

resource "aws_db_instance" "main" {
    identifier = "${var.project_name}-${var.environment}-db"
    engine = "mysql"
    engine_version = "8.4"
    instance_class = var.instance_class
    allocated_storage = 20

    db_name = var.db_name
    username = var.db_username
    password = var.db_password

    vpc_security_group_ids = [aws_security_group.rds.id]
    publicly_accessible = true
    skip_final_snapshot = true

    tags = {
        Name = "${var.project_name}-${var.environment}-db"
    }
}