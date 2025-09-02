resource "aws_db_instance" "kami_db" {
  engine = "postgres"
  engine_version = var.db_version
  instance_class = var.db_instance_class
  allocated_storage = 10
  db_name = var.db_name
  username = var.db_username
  password = var.db_password
  publicly_accessible = true
  vpc_security_group_ids = [ aws_security_group.kami_rds_sg.id ]
  db_subnet_group_name = aws_db_subnet_group.db_public.name
  depends_on = [ aws_vpc.kamila_vpc ]
}
locals {
  rds_endpoint = element(split(":", aws_db_instance.kami_db.endpoint), 0)
}

output "rds_endpoint" {
  value = local.rds_endpoint
}
