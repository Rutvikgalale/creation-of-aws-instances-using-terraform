resource "aws_s3_bucket" "mybucket"{
bucket = "${var.my_env}-bkt"
}

