# Target group for alb
resource "aws_lb_target_group" "tg1" {
  name     = "ntc-tg"
  port     = 80
  protocol = "HTTP"
  target_type = "instance"
  vpc_id   = aws_vpc.my-vpc.id

    health_check {

    enabled = true
    healthy_threshold = 3
    interval = 10
    matcher = 200
    path = "/"
    port = "traffic-port"
    timeout = 6
    unhealthy_threshold = 3

 }
 depends_on = [ aws_vpc.my-vpc ]
}

 # target_group_attachment to instance

 resource "aws_lb_target_group_attachment" "tgattache1" {
  target_group_arn = aws_lb_target_group.tg1.arn
  target_id        = aws_instance.server1.id
  port             = 80
}

 resource "aws_lb_target_group_attachment" "tgattache2" {
  target_group_arn = aws_lb_target_group.tg1.arn
  target_id        = aws_instance.server2.id
  port             = 80
}
#ALB

resource "aws_lb" "lb" {
    name = "ntc-alb"
    load_balancer_type = "application"
    security_groups = [ aws_security_group.web_sg.id]
    subnets = [ aws_subnet.public1.id, aws_subnet.public2.id]
    enable_deletion_protection = false

}

# Create listener for LB

resource "aws_lb_listener" "listener" {
    load_balancer_arn = aws_lb.lb.arn
    port = 80
    protocol = "HTTP"
    default_action {
      type = "forward"
      target_group_arn = aws_lb_target_group.tg1.arn
    }
}