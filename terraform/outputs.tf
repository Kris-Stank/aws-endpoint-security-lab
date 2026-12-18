output "instance_id" {
  description = "ID of the monitored EC2 instance"
  value       = aws_instance.monitored_instance.id
}

output "instance_public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = aws_instance.monitored_instance.public_ip
}

output "vpc_id" {
  description = "ID of the created VPC"
  value       = aws_vpc.main.id
}