variable "project_name" {
  description = "Name prefix for project resources"
  type        = string
  default     = "starttech"
}

variable "bucket_name" {
  description = "Globally unique name for the frontend S3 bucket"
  type        = string
}

variable "ecr_repository_name" {
  description = "Name of the backend ECR repository"
  type        = string
  default     = "starttech-backend-api"
}