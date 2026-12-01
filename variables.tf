variable "aws_region" {
  description = "AWS region for the resources"
  type        = string
  default     = "us-east-1"
}

variable "availability_zone" {
  description = "Availability zone for public and private subnets"
  type        = string
  default     = "us-east-1a"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "172.16.0.0/16"
}

variable "private_subnet_cidr" {
  description = "CIDR block for the private subnet"
  type        = string
  default     = "172.16.1.0/24"
}

variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet"
  type        = string
  default     = "172.16.2.0/24"
}

variable "map_public_ip_on_launch" {
  description = "Whether instances launched in the public subnet receive a public IP by default"
  type        = bool
  default     = true
}

variable "instance_ami" {
  description = "AMI ID for the EC2 instance"
  type        = string
  default     = "ami-61ad6e59d7b0"
}

variable "instance_type" {
  description = "Instance type for the EC2 instance"
  type        = string
  default     = "t2.micro"
}

variable "ec2_name" {
  description = "Name tag for the EC2 instance"
  type        = string
  default     = "ec2"
}

variable "s3_bucket_name" {
  description = "Globally unique name for the S3 bucket"
  type        = string
  default     = "s3-dev-omar23142"
}

variable "environment" {
  description = "Environment tag value"
  type        = string
  default     = "Dev"
}