resource "aws_db_subnet_group" "rds" {
  name       = "${var.namespace}-${var.environment}-db-subnet-group"
  subnet_ids = var.subnet_ids
  tags = {
    Name = "${var.namespace}-${var.environment}-db-subnet-group"
  }
}

resource "aws_db_instance" "this" {
  identifier             = "${var.namespace}-${var.environment}-db"
  engine                 = "postgres"
  engine_version         = "15"
  instance_class         = "db.t3.micro"
  allocated_storage      = 20
  name                   = "appdb"
  username               = "appuser"
  password               = var.db_password
  db_subnet_group_name   = aws_db_subnet_group.rds.name
  vpc_security_group_ids = var.security_group_ids
  skip_final_snapshot    = true
  publicly_accessible    = false
  multi_az               = false
  tags = {
    Name = "${var.namespace}-${var.environment}-db"
  }
}
