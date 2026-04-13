resource "aws_lb" "app_alb" {
  name               = "app-alb"
  load_balancer_type = "application"
  internal           = false
  subnets = var.subnets
  security_groups = [var.ALB_Sg]
  }


# adding listener to ALB

resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.app_alb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type = "forward"

    forward {
      target_group {
        arn    = var.target_groups["mobile"]
        weight = 1
      }

      target_group {
        arn    = var.target_groups["laptop"]
        weight = 1
      }

      target_group {
        arn    = var.target_groups["tablet"]
        weight = 1
      }
    }
  }
}
