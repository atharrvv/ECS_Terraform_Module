variable "cluster_id" {
  description = "ECS Cluster ID"
  type        = string
}

variable "task_definition_arn" {
  description = "ECS Task Definition ARN"
  type        = string
}

variable "cluster_name" {
  description = "ECS Cluster name from cluster module"
  type        = string
}


variable "alb_name" {
    description = "value for alb name"
    type = string
    default = "application-load-balancer"  
}

variable "alb_type" {
    description = "value for alb type"
    type = string
    default = "application"
  
}

variable "alb_internal" {
    description = "value for alb internal"
    type = bool
    default = true
}

variable "security_groups" {
    description = "value for security groups"
    type = list(string)
    default = ["sg-0ee427e0cb230c13a"]  
}

variable "subnets" {
    description = "value for subnets"
    type = list(string)
    default = ["subnet-08486d852155adfcd",  "subnet-0b8c67f1d57690539"]  
}

variable "alb_target_group_name" {
    description = "value for alb target group name"
    type = string
    default = "ecs-target-group"   
}

variable "alb_target_group_port" {
    description = "value for alb target group port"
    type = number
    default = 80   
}

variable "alb_target_group_protocol" {
    description = "value for alb target group protocol"
    type = string
    default = "HTTP"
}

variable "vpc_id" {
    description = "value for vpc id"
    type = string
    default = "vpc-05ab5859b2d7e6b91"
}


variable "alb_listener_name" {
    description = "value for alb listener name"
    type = string
    default = "alb-listener"   
  
}

variable "alb_listener_port" {
    description = "value for alb listener port"
    type = number
    default = 80   
}

variable "alb_listener_protocol" {
    description = "value for alb listener protocol"
    type = string
    default = "HTTP"
}

variable "service_name" {
    description = "value for ecs service name"
    type = string
    default = "service"
  
}

variable "aws_launch_template_name" {
    description = "value for aws launch template name"
    type = string
    default = "launch-template"
  
}

variable "ami_id" {
    description = "value for ami id"
    type = string
    default = "ami-000322c84e9ff1be2"  # Amazon Linux 2 AMI (HVM), SSD Volume Type
}

variable "instance_type" {
    description = "value for instance type"
    type = string
    default = "t3.micro"
}

variable "availability_zones" {
    description = "List of availability zones"
    type = list(string)
    default = ["ap-northeast-1a", "ap-northeast-1c"]
}

variable "capacity_provider_name" {
    description = "value for capacity provider name"
    type = string
    default = "capacity-provider"
  
}
