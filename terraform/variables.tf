
variable "aws_region" {
  description = "AWS region for StartTech infrastructure"
  type        = string
  default     = "eu-west-1"
}

variable "project_name" {
  description = "Name of the StartTech project"
  type        = string
  default     = "starttech"
}

variable "frontend_bucket_name" {
  description = "Globally unique S3 bucket name"
  type        = string
  default     = "starttech-frontend-bucket-sophiatfakoya13-2026"
}

variable "ecr_repository_name" {
  description = "Name of the backend ECR repository"
  type        = string
  default     = "starttech-backend-api"
}


variable "alb_domain_name" {
  description = "DNS name of the backend Application Load Balancer"
  type        = string
  default     = "k8s-default-starttec-5665489934-1731273730.eu-west-1.elb.amazonaws.com"
}
