resource "aws_lb_target_group" "target" {
  name = "${var.project}-lb_target"
  port = 80
  protocol = "HTTP"
  vpc_id = aws_vpc.main.id

  health_check {
    path = "/"
    interval = 30
    timeout  = 4
    healthy_threshold = 2
    unhealthy_threshold = 3
  }
}

resource "aws_lb" "web" {
  name = "${var.project}-lb_web"
  internal = false
  load_balancer_type = "application"
  security_groups = [ aws_security_group.alb_sg ]
  subnets = [ for s in aws_subnet.public_subnet : s.id ]

  tags = {
    Name = "${var.project}-lb_web"
  }
}

resource "aws_lb_target_group_attachment" "ec2" {
  for_each = aws_instance.app
  target_group_arn = aws_lb_target_group.target.arn
  target_id = each.value
  port = 80
}

resource "aws_lb_listener" "alb" {
    load_balancer_arn = aws_lb.web.arn
    port = 80
    protocol = "HTTP"
    
    default_action {
      type = "forward"
      target_group_arn = aws_lb_target_group.target.arn
    }
}

