# Mobile Autoscaling Group

resource "aws_autoscaling_group" "Mobile_asg" {
  name = "Mobile-asg"

  min_size         = 1
  max_size         = 3
  desired_capacity = 2

  vpc_zone_identifier = var.subnets

  target_group_arns = [
    var.mobile_tg_arn
  ]

  launch_template {
    id      = var.mobile_lt_id
    version = "$Latest"
  }

  health_check_type         = "ELB"
  health_check_grace_period = 300

  tag {
    key                 = "Name"
    value               = "Mobile-asg-instance"
    propagate_at_launch = true
  }
}



# Laptop Autoscaling Group
resource "aws_autoscaling_group" "Laptop_asg" {
  name = "Laptop-asg"

  min_size         = 1
  max_size         = 3
  desired_capacity = 2

  vpc_zone_identifier = var.subnets

  target_group_arns = [
    var.laptop_tg_arn
  ]

  launch_template {
    id      = var.laptop_lt_id
    version = "$Latest"
  }

  health_check_type         = "ELB"
  health_check_grace_period = 300

  tag {
    key                 = "Name"
    value               = "laptop-asg-instance"
    propagate_at_launch = true
  }
}

# Tablet Autoscaling Group

resource "aws_autoscaling_group" "Tablet_asg" {
  name = "Tablet-asg"

  min_size         = 1
  max_size         = 3
  desired_capacity = 2

  vpc_zone_identifier = var.subnets

  target_group_arns = [
    var.tablet_tg_arn
  ]

  launch_template {
    id      = var.tablet_lt_id
    version = "$Latest"
  }

  health_check_type         = "ELB"
  health_check_grace_period = 300

  tag {
    key                 = "Name"
    value               = "tablet-asg-instance"
    propagate_at_launch = true
  }
}
