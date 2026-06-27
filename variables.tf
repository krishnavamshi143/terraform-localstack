variable "bucket_name" {
  description = "The name of the S3 bucket to create"
  type        = string
  default     = "mytestbucket"
}

variable "environment" {
  description = "The environment this bucket belongs to"
  type        = string
  default     = "dev"
}