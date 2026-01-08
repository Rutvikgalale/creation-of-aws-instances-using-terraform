[rutvik@localhost aws_infra]$ cat ../ec2.tf
# 1. key
resource "aws_key_pair" "key-pair"{
key_name = "practice-key"
public_key = file("/home/rutvik/.ssh/id_rsa.pub")
}

# 2. vpc & security groups
resource "aws_default_vpc" "practice-vpc"{

}

resource "aws_security_group" "practice-security-group"{
vpc_id = aws_default_vpc.practice-vpc.id # interpollation

# incomming traffic
ingress{
from_port = 22
to_port = 22
protocol = "TCP"
cidr_blocks = ["0.0.0.0/0"]
}

# outgoing traffic
egress{
from_port = 0
to_port = 0
protocol = "-1"
cidr_blocks = ["0.0.0.0/0"]
}
}

resource "aws_instance" "myinstance"{
ami = var.ami_id
instance_type = var.instance_type
count = var.instance_count
key_name = aws_key_pair.key-pair.key_name
security_groups = [aws_security_group.practice-security-group.name]

}
