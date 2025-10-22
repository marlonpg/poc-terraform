# Input variable for AWS region - allows customization of deployment region
variable "aws_region" {
  description = "AWS region"     # Human-readable description
  type        = string          # Variable type (string, number, bool, list, map)
  default     = "us-east-1"     # Default value if not specified
}

# Input variable for project name - used in resource naming
variable "project_name" {
  description = "Name of the project"  # Human-readable description
  type        = string                 # Variable type
  default     = "terraform-poc"        # Default value if not specified
}