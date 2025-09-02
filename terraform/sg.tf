resource "aws_security_group" "kami_app_sg" {
    description = "Security group for kamila app"
    name = "kami_app_sg"
    depends_on = [ aws_vpc.kamila_vpc ]
    vpc_id = aws_vpc.kamila_vpc.id
}

data "http" "my_ip" {
  url = "https://checkip.amazonaws.com/"
}

resource "aws_vpc_security_group_ingress_rule" "app_access" {
  description = "Allow http access from local vscode"
  security_group_id = aws_security_group.kami_app_sg.id
  from_port = 3000
  to_port = 3000
  ip_protocol = "tcp"
  cidr_ipv4 = "0.0.0.0/0"
}

resource "aws_vpc_security_group_ingress_rule" "all_acess" {
  description = "Allow all access from local vscode"
  security_group_id = aws_security_group.kami_app_sg.id
  ip_protocol = "-1"
  cidr_ipv4 = "${chomp(data.http.my_ip.response_body)}/32"
}

resource "aws_vpc_security_group_egress_rule" "allow_out" {
  security_group_id = aws_security_group.kami_app_sg.id
  cidr_ipv4 = "0.0.0.0/0"
  ip_protocol = "-1"
}

resource "aws_security_group" "kami_rds_sg" {
    description = "Security group for kamila rds"
    name = "kami_rds_sg"
    depends_on = [ aws_vpc.kamila_vpc ]
    vpc_id = aws_vpc.kamila_vpc.id
    
}

resource "aws_vpc_security_group_ingress_rule" "db_access" {
  description = "Allow postgresql access from local vscode"
  security_group_id = aws_security_group.kami_rds_sg.id
  ip_protocol = "tcp"
  from_port = 5432
  to_port = 5432
  cidr_ipv4 = "${chomp(data.http.my_ip.response_body)}/32"
}

resource "aws_vpc_security_group_ingress_rule" "local_db_access" {
  description = "Allow postgresql access from app security group"
  security_group_id = aws_security_group.kami_rds_sg.id
  ip_protocol = "-1"
  referenced_security_group_id = aws_security_group.kami_app_sg.id
}
