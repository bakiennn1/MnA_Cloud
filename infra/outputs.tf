output "alb_dns_name" {
 value = aws_lb.web.dns_name 
 description = "DNS ALB untuk akses aplikasi"
}

output "rds_endpoint" {
 value = aws_db_instance.mysql.address
 sensitive = true
}

output "prometheus_targets" {
 value = [for i in aws_instance.app : "${i.private_ip}:9100"]
}
