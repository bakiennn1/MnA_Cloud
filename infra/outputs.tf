output "alb_dns_name" {
 value = aws_lb.web.dns_name 
 description = "DNS ALB untuk akses aplikasi"
}

output "prometheus_targets" {
 value = ["${aws_instance.app.private_ip}:9100"]
}
