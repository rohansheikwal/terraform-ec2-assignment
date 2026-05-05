# ============================================================
# main.tf - AWS EC2 Instance using Terraform
# Assignment: Terraform Basics (AWS)
# ============================================================

# ----------------------------
# Provider Configuration
# ----------------------------
provider "aws" {
  region = "ap-south-1"
}

# ----------------------------
# EC2 Resource
# ----------------------------
resource "aws_instance" "my_instance" {
  ami           = "ami-0f58b397bc5c1f2e8"
  instance_type = "t2.micro"

  tags = {
    Name = "Terraform-Student-Instance"
  }
}

# ----------------------------
# Output
# ----------------------------
output "instance_public_ip" {
  description = "The public IP address of the EC2 instance"
  value       = aws_instance.my_instance.public_ip
}

output "instance_id" {
  description = "The ID of the EC2 instance"
  value       = aws_instance.my_instance.id
}
