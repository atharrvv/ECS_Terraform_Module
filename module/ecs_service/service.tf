# ####################### Application Load Balancer ########################

resource "aws_lb" "load-balancer" {
  name               = var.alb_name
  internal           = var.alb_internal
  load_balancer_type = var.alb_type
  security_groups    = var.security_groups
  subnets            = var.subnets
  # subnets          = [aws_subnet.public_subnet1.id, aws_subnet.public_subnet2.id]
  
  enable_deletion_protection = false

  tags = {
    Environment = "production"
  }
}

#################################################### Listener & Target Group #####################################

resource "aws_lb_target_group" "aws-alb-target-group" {
  name     = var.alb_target_group_name
  port     = var.alb_target_group_port
  protocol = var.alb_target_group_protocol
  vpc_id   = var.vpc_id
}


resource "aws_lb_listener" "alb-listener" {
  load_balancer_arn = aws_lb.load-balancer.arn
  port              = var.alb_listener_port
  protocol          = var.alb_listener_protocol

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.aws-alb-target-group.arn
  }
}


# ############################# Service #####################################

resource "aws_ecs_service" "aws-ecs-service" {
  name            = var.service_name
  cluster         = var.cluster_id 
  task_definition = var.task_definition_arn
  desired_count   = 3
#   iam_role        = aws_iam_role.aws-ecs-cluster-role.arn
  # depends_on      = [aws_iam_role_policy_attachment.aws-ecs-task-execution-policy]

  ordered_placement_strategy {
    type  = "binpack"
    field = "cpu"
  }

  load_balancer {
    target_group_arn = aws_lb_target_group.aws-alb-target-group.arn
    container_name   = "first"
    container_port   = 80
  }

  placement_constraints {
    type       = "memberOf"
    expression = "attribute:ecs.availability-zone in [us-west-2a, us-west-2b]"
  }
}


################################## Auto Scaling #####################################

resource "aws_launch_template" "aws-launch-template" {
  name_prefix   = var.aws_launch_template_name
  image_id      = var.ami_id
  instance_type = var.instance_type
}

resource "aws_autoscaling_group" "aws-autoscaling-group" {
  availability_zones = var.availability_zones
  desired_capacity   = 0
  max_size           = 0
  min_size           = 0

  launch_template {
    id      = aws_launch_template.aws-launch-template.id
    version = "$Latest"
  }
}

resource "aws_ecs_capacity_provider" "ecs-capacity-provider" {
  name = var.capacity_provider_name

  auto_scaling_group_provider {
    auto_scaling_group_arn         = aws_autoscaling_group.aws-autoscaling-group.arn
    # managed_termination_protection = "ENABLED"

    managed_scaling {
      maximum_scaling_step_size = 1000
      minimum_scaling_step_size = 1
      status                    = "ENABLED"
      target_capacity           = 10
    }
  }
}


resource "aws_ecs_cluster_capacity_providers" "ecs-cluster-capacity-providers" {
  cluster_name = var.cluster_name

#   capacity_providers = ["FARGATE"]

  capacity_providers = [
    aws_ecs_capacity_provider.ecs-capacity-provider.name,
    "FARGATE"
  ]

  default_capacity_provider_strategy {
    base              = 1
    weight            = 100
    capacity_provider = "FARGATE"
  }
}
