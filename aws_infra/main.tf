module "dev-app"{
source = "./aws_infra"
my_env = dev
instance_type = "t2.micro"
ami_id = 
instance_count = 1
}

module "STG-app"{
source = "./aws_infra"
my_env = STG
instance_type = t3.micro
ami_id =
instance_count = 2
}

module "PRD-app"{
source = "./aws_infra"
my_env = PRD
instance_type = "t2.large"
ami_id = 
instance_count = 3
}
