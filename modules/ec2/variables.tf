variable "private_subnet_ids" {
  description = "Private subnet IDs for EC2"
  type        = list(string)
}

variable "app_security_group_id" {
  description = "Application security group ID"
  type        = string
}
