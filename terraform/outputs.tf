output "vpc_id" {
  value = aws_vpc.kamila_vpc.id 
}
output "public_ip" {
  value = aws_instance.kami_app_instance.public_ip
}

output "DB_HOST" {
  value = local.rds_endpoint
}

output "DB_USER" {
  value = aws_db_instance.kami_db.username
}   

output "DB_PASS" {
  value = aws_db_instance.kami_db.password
  sensitive = true
}

output "DB_NAME" {
  value = aws_db_instance.kami_db.db_name
}

output "bucket_name" {
  value = aws_s3_bucket.app_images.bucket  
}

output "postgress_connection" {
  description = "string de conexao com o banco de dados"
  value = "postgresql://${aws_db_instance.kami_db.username}:${aws_db_instance.kami_db.password}@${local.rds_endpoint}:5432/${aws_db_instance.kami_db.db_name}?sslmode=disable"
  sensitive = true
}