resource "aws_instance" "kami_app_instance" {
    ami = "ami-0e86e20dae9224db8"
    instance_type = "t3.micro"
    associate_public_ip_address = true
    key_name = "newkeypair"
    vpc_security_group_ids = [ aws_security_group.kami_app_sg.id ]
    subnet_id = aws_subnet.public_subnet.id
    depends_on = [ aws_s3_bucket.app_images, aws_vpc.kamila_vpc ]
    user_data = <<-EOF
                #!/bin/bash

                # git clone
                git clone https://github.com/verma-kunal/nodejs-mysql.git /home/ubuntu/nodejs-mysql
                cd /home/ubuntu/nodejs-mysql

                #install nodejs
                sudo apt update -y
                sudo apt install -y nodejs npm

                #edit env vars
                echo "DB_HOST=${local.rds_endpoint}" | sudo tee .env
                echo "DB_USER=${aws_db_instance.kami_db.username}" | sudo tee -a .env
                sudo echo "DB_PASS=${aws_db_instance.kami_db.password}" | sudo tee -a .env
                echo "DB_NAME=${aws_db_instance.kami_db.db_name}" | sudo tee -a .env
                echo "TABLE_NAME=users" | sudo tee -a .env
                echo "PORT=3000" | sudo tee -a .env

                # start server
                npm install
                echo "up and running" | sudo tee output.txt
                EOF 
    user_data_replace_on_change = true
    
    provisioner "local-exec" {
      command = templatefile("windows-ssh-config.tpl", {
      hostname = self.public_ip,
      user = "ubuntu",
      identityfile = "mtckey"
    })
    interpreter = ["powershell", "-Command"] 
      
    }
}

