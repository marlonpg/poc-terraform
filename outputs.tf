# Output value for bucket name - displays the actual bucket name after creation
output "bucket_name" {
  description = "Name of the S3 bucket"        # Human-readable description
  value       = aws_s3_bucket.example.bucket   # Reference to the bucket's name attribute
}

# Output value for bucket ARN - displays the Amazon Resource Name of the bucket
output "bucket_arn" {
  description = "ARN of the S3 bucket"      # Human-readable description
  value       = aws_s3_bucket.example.arn   # Reference to the bucket's ARN attribute
}