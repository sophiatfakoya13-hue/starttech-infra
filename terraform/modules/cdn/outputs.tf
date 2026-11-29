output "cloudfront_distribution_id" {
  description = "ID of the StartTech CloudFront distribution"
  value       = aws_cloudfront_distribution.main.id
}

output "cloudfront_distribution_domain_name" {
  description = "Domain name of the StartTech CloudFront distribution"
  value       = aws_cloudfront_distribution.main.domain_name
}

output "cloudfront_distribution_arn" {
  description = "ARN of the StartTech CloudFront distribution"
  value       = aws_cloudfront_distribution.main.arn
}
