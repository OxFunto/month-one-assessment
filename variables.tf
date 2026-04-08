variable "region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "us-east-1"
}
variable "instance_type_web" {
  description = "Instance type for web servers and bastion"
  type        = string
  default     = "t3.micro"
}
variable "instance_type_db" {
  description = "Instance type for database server"
  type        = string
  default     = "t3.small"
}
variable "your_ip" {
  description = "Your IP address for bastion SSH access"
  type        = string
  default     = "102.89.82.71/32"
}

variable "key_name" {
  description = "Name of the AWS key pair for SSH access"
  type        = string
}

