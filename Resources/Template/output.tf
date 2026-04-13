output "Templates" {
  value = {
    mobile = aws_launch_template.Mobile_Template.id
    laptop = aws_launch_template.Laptop_Template.id
    tablet = aws_launch_template.Tablet_Template.id
  }
}