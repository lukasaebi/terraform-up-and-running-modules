output "public_ip" {
  description = "The domain name of the load balancer"
  value       = aws_lb.example.dns_name
}

output "autoscaling_group_name" {
  description = "The name of the autoscaling group"
  value       = aws_autoscaling_group.example.name
}

output "alb_dns_name" {
  description = "The DNS name of the application load balancer"
  value       = aws_lb.example.dns_name
}

output "alb_security_group_id" {
  description = "The ID of the Security Group attached to the load balancer"
  value       = aws_security_group.alb.id
}
