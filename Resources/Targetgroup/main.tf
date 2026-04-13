resource "aws_lb_target_group" "Mobile_TG" {
  name     = var.name1
  port     = 80
  protocol = "HTTP"
  target_type = "instance"
  vpc_id      = "vpc-07ac56693de4cb533"   
  health_check {
    path = "/mobile/"
  }
}

resource "aws_lb_target_group" "Laptop_TG" {
  name        = var.name2
  port        = 80
  protocol    = "HTTP"
  target_type = "instance"
  vpc_id      = "vpc-07ac56693de4cb533"   
  health_check {
    path = "/laptop/"
  }
}

resource "aws_lb_target_group" "Tablet_TG" {
  name        = var.name3
  port        = 80
  protocol    = "HTTP"
  target_type = "instance"
  vpc_id      = "vpc-07ac56693de4cb533"   
  health_check {
    path = "/tablet/"
  }
}
