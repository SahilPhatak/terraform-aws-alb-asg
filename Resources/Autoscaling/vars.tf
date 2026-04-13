variable "subnets" {
  type = list(string)
}

variable "mobile_tg_arn" {
  type = string
}

variable "mobile_lt_id" {
  type = string
}

# for laptop autoscaling group
variable "laptop_tg_arn" {
  type = string
}

variable "laptop_lt_id" {
  type = string
}

# for tablet autoscaling group
variable "tablet_tg_arn" {
  type = string
}

variable "tablet_lt_id" {
  type = string
}