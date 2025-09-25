resource "aws_ecs_cluster" "aws-ecs-cluster" {
  name = var.ecs_name

  setting {
    name  = "containerInsights"
    value = "enabled"
  }
}