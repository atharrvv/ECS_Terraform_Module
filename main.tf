# ECS Cluster Module
module "ecs_cluster" {
  source = "./module/ecs_cluster"
  ecs_name = "my-cluster"
}

# ECS Tasks Module  
module "ecs_tasks" {
  source = "./module/ecs_tasks"
  task_definition_family_name = "my-task"
  
  # Update container definition to match what your service expects
  container_definitions = [
    {
      name      = "first"  # This matches the container_name in your service load balancer config
      image     = "nginx:latest"
      cpu       = 256
      memory    = 512
      essential = true
      portMappings = [
        {
          containerPort = 80
          hostPort      = 0  # Dynamic port mapping for ALB
        }
      ]
    }
  ]
}

# ECS Service Module
module "ecs_service" {
  source = "./module/ecs_service"
  
  # Required arguments from other modules
  cluster_id          = module.ecs_cluster.cluster_id
  cluster_name        = module.ecs_cluster.cluster_name    # ADDED: This was missing
  task_definition_arn = module.ecs_tasks.task_definition_arn
  
  # Service configuration
  service_name = "my-ecs-service"
  
  # ALB Configuration - Update these with your actual values
  alb_name                   = "my-application-lb"
  alb_internal               = false  # Internet-facing ALB
  alb_target_group_name      = "my-app-target-group"
  alb_target_group_port      = 80
  alb_target_group_protocol  = "HTTP"
  
  # Network Configuration - Update these with your actual values
  vpc_id          = "vpc-05ab5859b2d7e6b91"  # Replace with your VPC ID
  subnets         = ["subnet-08486d852155adfcd", "subnet-0b8c67f1d57690539"]  # Replace with your subnet IDs
  security_groups = ["sg-0ee427e0cb230c13a"]  # Replace with your security group ID
  
  # Auto Scaling Configuration
  ami_id             = "ami-0c02fb55956c7d316"  # Amazon Linux 2 AMI for us-west-2
  instance_type      = "t3.micro"
  availability_zones = ["us-west-2a", "us-west-2b"]
  capacity_provider_name = "my-capacity-provider"
  
  # Ensure proper dependency order
  depends_on = [
    module.ecs_tasks  # Ensures IAM roles are created first
  ]
}

# Outputs
output "cluster_name" {
  description = "Name of the ECS cluster"
  value       = module.ecs_cluster.cluster_name
}

output "cluster_id" {
  description = "ID of the ECS cluster"
  value       = module.ecs_cluster.cluster_id
}

output "task_definition_arn" {
  description = "ARN of the task definition"
  value       = module.ecs_tasks.task_definition_arn
}

output "service_name" {
  description = "Name of the ECS service"
  value       = module.ecs_service.name
}



# # Root main.tf
# module "ecs_cluster" {
#   source = "./module/ecs_cluster"
#   ecs_name = "my-cluster"
# }
# # This creates: module.ecs_cluster.cluster_id (from cluster module's output.tf)

# module "ecs_tasks" {
#   source = "./module/ecs_tasks"
#   task_definition_family_name = "my-task"
# }
# # This creates: module.ecs_tasks.task_definition_arn (from task module's output.tf)

# module "ecs_service" {
#   source = "./module/ecs_service"
  
#   # Pass the outputs from above modules as inputs to this module
#   cluster_id          = module.ecs_cluster.cluster_id      # ← Access cluster output
#   task_definition_arn = module.ecs_tasks.task_definition_arn  # ← Access task output
# }
