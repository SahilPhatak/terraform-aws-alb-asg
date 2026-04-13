# AWS Launch Template for Mobile 
resource "aws_launch_template" "Mobile_Template" {
  name   = "Mobile-lt"
  image_id      = var.ami_id
  instance_type = var.instance_type
  network_interfaces {
    associate_public_ip_address = true
    security_groups             = [var.instance_sg]
  }
  key_name = "vpc"
  user_data  = base64encode(<<EOF
#!/bin/bash
dnf update -y
dnf install -y httpd
echo "<h1>Hello from Mobile</h1>" >> /var/www/html/index.html
hostname >> /var/www/html/index.html
systemctl start httpd
systemctl enable httpd
EOF
  )
  tag_specifications {
    resource_type = "instance"
    tags = {
      Name = "Mobile-instance"
    }
  }
}


# AWS Launch Template for Laptop
resource "aws_launch_template" "Laptop_Template" {
  name   = "Laptop-lt"
  image_id      = var.ami_id
  instance_type = var.instance_type
  network_interfaces {
    associate_public_ip_address = true
    security_groups             = [var.instance_sg]
  }
  key_name = "vpc"
  user_data = base64encode( <<EOF
#!/bin/bash
dnf update -y
dnf install -y httpd
echo "<h1>Hello from Laptop</h1>" >> /var/www/html/index.html
hostname >> /var/www/html/index.html
systemctl start httpd
systemctl enable httpd
EOF
  )
  tag_specifications {
    resource_type = "instance"
    tags = {
      Name = "Laptop-instance"
    }
  }
}


# AWS Launch Template for Tablet
resource "aws_launch_template" "Tablet_Template" {
  name   = "Tablet-lt"
  image_id      = var.ami_id
  instance_type = var.instance_type
  network_interfaces {
    associate_public_ip_address = true
    security_groups             = [var.instance_sg]
  }

  key_name = "vpc"
  user_data = base64encode( <<EOF
#!/bin/bash
dnf update -y
dnf install -y httpd
echo "<h1>Hello from Tablet</h1>" >> /var/www/html/index.html
hostname >> /var/www/html/index.html
systemctl start httpd
systemctl enable httpd
EOF
  )
  tag_specifications {
    resource_type = "instance"
    tags = {
      Name = "Tablet-instance"
    }
  }
}

