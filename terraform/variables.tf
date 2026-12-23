
variable "aws_region" {
  description = "AWS region for Employee Management project"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Project name"
  type        = string
  default     = "Employee-Management"
}

variable "vpc_id" {
  description = "Existing Employee VPC ID"
  type        = string
  default     = "vpc-094d38befed185500"
}

variable "vpc_cidr" {
  description = "Existing VPC CIDR block"
  type        = string
  default     = "10.0.0.0/16"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "Production"
}

variable "common_tags" {
  description = "Common resource tags"
  type        = map(string)

  default = {
    Project     = "Employee-Management"
    Environment = "Production"
    ManagedBy   = "Terraform"
  }
}

