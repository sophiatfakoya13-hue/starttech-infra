variable "project_name" {
  description = "Name prefix for CDN resources"
  type        = string
  default     = "starttech"
}

variable "frontend_bucket_name" {
  description = "Name of the private S3 frontend bucket"
  type        = string
}

variable "frontend_bucket_domain_name" {
  description = "Regional domain name of the S3 frontend bucket"
  type        = string
}

variable "alb_domain_name" {
  description = "DNS name of the backend Application Load Balancer"
  type        = string
}