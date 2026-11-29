variable "project_name" {
  description = "Name prefix for database resources"
  type        = string
  default     = "starttech"
}

variable "vpc_id" {
  description = "VPC ID for Redis"
  type        = string
}

variable "private_subnet_ids" {
  description = "Private subnet IDs for Redis"
  type        = list(string)
}

variable "eks_security_group_id" {
  description = "EKS cluster security group allowed to access Redis"
  type        = string
}