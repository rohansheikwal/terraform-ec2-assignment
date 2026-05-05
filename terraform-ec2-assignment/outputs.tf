# ============================================================
# outputs.tf - Output Values
# ============================================================

output "instance_public_ip" {
  description = "The public IP address of the EC2 instance"
  value       = aws_instance.my_instance.public_ip
}

output "instance_id" {
  description = "The unique ID of the EC2 instance"
  value       = aws_instance.my_instance.id
}

output "instance_public_dns" {
  description = "The public DNS name of the EC2 instance"
  value       = aws_instance.my_instance.public_dns
}

output "instance_state" {
  description = "The current state of the EC2 instance"
  value       = aws_instance.my_instance.instance_state
}
