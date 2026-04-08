output "instance_public_ip" {
  description = "Public IP of the StatusPage EC2 instance"
  value       = aws_instance.statuspage.public_ip
}

output "db_endpoint" {
  description = "RDS PostgreSQL endpoint"
  value       = aws_db_instance.postgresql.endpoint
}

output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.statuspage.id
}
