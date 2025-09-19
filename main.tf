provider "aws" {
  region = "us-east-1"
}

# -------------------------
# EC2 Instance
# -------------------------
resource "aws_instance" "demo" {
  ami           = "ami-0c55b159cbfafe1f0"   # Amazon Linux 2 in us-east-1
  instance_type = "t2.micro"

  tags = {
    Name = "DemoEC2"
  }
}

# -------------------------
# S3 Bucket
# -------------------------
resource "aws_s3_bucket" "demo" {
  bucket = "demo-bucket-terraform-12345"   # must be globally unique
  acl    = "private"

  tags = {
    Name = "DemoBucket"
  }
}

# -------------------------
# IAM User
# -------------------------
resource "aws_iam_user" "demo" {
  name = "DemoUser"
}

# -------------------------
# Outputs
# -------------------------
output "ec2_instance_id" {
  value = aws_instance.demo.id
}

output "ec2_instance_public_ip" {
  value = aws_instance.demo.public_ip
}

output "s3_bucket_arn" {
  value = aws_s3_bucket.demo.arn
}

output "iam_user_arn" {
  value = aws_iam_user.demo.arn
}

