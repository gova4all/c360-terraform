resource "aws_lb" "c360_alb" {
  name               = "c360-agent-alb"
  internal           = true
  load_balancer_type = "application"
  subnets            = [aws_subnet.private_subnet.id]
}

resource "aws_lb_target_group" "tg" {
  name     = "c360-agent-tg"
  port     = 8000
  protocol = "HTTP"
  vpc_id   = aws_vpc.c360_vpc.id
}

resource "aws_lb_listener" "listener" {
  load_balancer_arn = aws_lb.c360_alb.arn
  port              = "80"
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.tg.arn
  }
}