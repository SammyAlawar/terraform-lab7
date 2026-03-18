variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "us-east-1"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "172.16.0.0/16"
}

variable "public_subnet_1" {
  description = "CIDR block for the first public subnet"
  type        = string
  default     = "172.16.1.0/24"
}

variable "public_subnet_2" {
  description = "CIDR block for second public subnet (In a seperate AZ)"
  type        = string
  default     = "172.16.2.0/24"
}
variable "private_subnet_1" {
  description = "CIDR block for the first private subnet"
  type        = string
  default     = "172.16.3.0/24"
}

variable "private_subnet_2" {
  description = "CIDR block for the second private subnet (In a seperate AZ)"
  type        = string
  default     = "172.16.4.0/24"
}

variable "key_name" {
  description = "Name of the SSH key pair"
  type        = string
}

