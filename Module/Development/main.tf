module "Target_group" {
    source = "../../Resources/Targetgroup"
    name1 = "Mobile-TG"
    name2 = "Laptop-TG"
    name3 = "Tablet-TG"
}


module "Loadbalncer" {
    source = "../../Resources/Loadbalancer"
    subnets = [
               "subnet-0ae3dbee7b60b3021", # ap-south-1a
                "subnet-0d5facd0fa98dc597", # ap-south-1b
                "subnet-007b15838dcb8d6d9"  # ap-south-1c
]
    ALB_Sg = "sg-0b7f9541e14b0d64f"
    target_groups = module.Target_group.target_groups
}


# Mobile Instance Launch Template
module "Template"{
    source = "../../Resources/Template"
    ami_id = "ami-00ca570c1b6d79f36"  # Amazon Linux
    instance_type = "t3.micro"
    instance_sg = "sg-0b7f9541e14b0d64f"
} 

# Autoscaling Module
module "Autoscaling" {
    source = "../../Resources/Autoscaling"
    subnets = [
               "subnet-0ae3dbee7b60b3021", # ap-south-1a
                "subnet-0d5facd0fa98dc597", # ap-south-1b
                "subnet-007b15838dcb8d6d9"  # ap-south-1c
]
    mobile_tg_arn = module.Target_group.target_groups["mobile"]
    mobile_lt_id = module.Template.Templates["mobile"]
    laptop_tg_arn = module.Target_group.target_groups["laptop"]
    laptop_lt_id = module.Template.Templates["laptop"]
    tablet_tg_arn = module.Target_group.target_groups["tablet"]
    tablet_lt_id = module.Template.Templates["tablet"]
}