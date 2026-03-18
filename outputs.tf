output "vpc_id" {
  description = "ID of the VPC"
  value       = aws_vpc.main.id
}

output "alb_dns_name" {
  description = "DNS name of the public web Application Load Balancer"
  value       = aws_lb.web.dns_name
}

output "backend_alb_dns_name" {
  description = "DNS name of the internal backend Application Load Balancer"
  value       = aws_lb.backend.dns_name
}

output "bastion_public_ip" {
  description = "Public IP of the bastion host"
  value       = aws_instance.bastion.public_ip
}

output "web_asg_name" {
  description = "Name of the web Auto Scaling Group"
  value       = aws_autoscaling_group.web.name
}

output "backend_asg_name" {
  description = "Name of the backend Auto Scaling Group"
  value       = aws_autoscaling_group.backend.name
}

output "app_secret_ssm_path" {
  description = "SSM path for the application secret"
  value       = aws_ssm_parameter.app_secret.name
}

output "app_env_ssm_path" {
  description = "SSM path for the application environment"
  value       = aws_ssm_parameter.app_env.name
}
