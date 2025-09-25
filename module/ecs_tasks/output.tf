output "task_definition_arn" {
  value = aws_ecs_task_definition.aws-ecs-task-defination.arn
}

output "task_definition_family" {
  value = aws_ecs_task_definition.aws-ecs-task-defination.family
}
