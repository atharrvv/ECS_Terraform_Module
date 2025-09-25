variable "task_definition_family_name" {
    description = "value for task definition family name"
    type = string
    default = "service"
  
}


variable "container_definitions" {
  description = "List of ECS container definitions"
  type = list(object({
    name         = string
    image        = string
    cpu          = number
    memory       = number
    essential    = bool
    portMappings = list(object({
      containerPort = number
      hostPort      = number
    }))
  }))

  default = [
    {
      name      = "first"
      image     = "nginx:latest"
      cpu       = 10
      memory    = 512
      essential = true
      portMappings = [
        {
          containerPort = 80
          hostPort      = 80
        }
      ]
    },
  ]
}