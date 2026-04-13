variable "subnets" {
  type = list(string)
}

variable "ALB_Sg" {
  type = string
}

variable "target_groups" {
  type = map(string)
}