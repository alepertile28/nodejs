variable "vpc_cidr" {
  description = "The CIDR block for the VPC"
  type        = string
  default     = "10.170.0.0/16"
}

variable "public_subnet_cidr" {
  description = "The CIDR block for the public subnet"
  type        = string
  default     = "10.170.1.0/24"
}

variable "public_subnetb_cidr" {
  description = "The CIDR block for the second public subnet"
  type        = string
  default     = "10.170.2.0/24"
}

variable "availability_zoneb" {
  description = "The availability zone for the second public subnet"
  type        = string
  default     = "us-east-1b"
}

variable "availability_zone" {
  description = "The availability zone for the public subnet"
  type        = string
  default     = "us-east-1a"
}


variable "ingress_app_ports" {
  description = "portas liberadas"
  type = list(number)
  default = [22, 80, 3000]
}

variable "db_instance_class" {
  description = "RDS instance class"
  type = string
  default = "db.t3.micro"
}

variable "db_name" {
  description = "RDS database name"
  type = string
  default = "somedb"
}

variable "db_username" {
  description = "RDS database username"
  type = string
  default = "someuser"
}

variable "db_password" {
  description = "RDS database password"
  type = string
  default = "somepass"
}

variable "db_version" {
  description = "version of postgresql"
  type = string
  default = "17.6"
}

variable "bucket_name" {
  description = "The name of the S3 bucket"
  type        = string
  default     = "bucket1"
}

variable "source_folder" {
  description = "The source folder to be uploaded to the S3 bucket"
  type        = string
  default     = "../nodejs-mysql/public/images"
}