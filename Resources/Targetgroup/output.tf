output "target_groups" {
  value = {
    mobile = aws_lb_target_group.Mobile_TG.arn
    laptop = aws_lb_target_group.Laptop_TG.arn
    tablet = aws_lb_target_group.Tablet_TG.arn
  }
}
