# Region where EC2 Instance will be deployed
variable "aws_region" {
  description = "AWS Region for infrastructure deployment"
  type        = string
  default     = "af-south-1"
}

# Name assigned to EC2 Instance
variable "instance_name" {
  description = "Name of EC2"
  type        = string
  default     = "devops-ec2"
}

# EC2 Instance Type
variable "instance_type" {
  description = "EC2 Instance Type"
  type        = string
  default     = "t3.micro"
}

# SSH Public Key Stored In Local Path
variable "public_key_path" {
  description = "Path to public key"
  type        = string
  default     = "~/.ssh/id_pub.rsa"
}

# CIDR range allowed to connect through SSH
variable "ssh_allowed_cidr" {
  description = "Public IP CIDR permitted to access SSH"
  type        = string

  validation {
    condition     = can(cidrhost(var.ssh_allowed_cidr, 0))
    error_message = "Provide a valid CIDR, for example 203.0.113.10/32"
  }
}

# Ubuntu version to deploy
variable "ubuntu_version" {
  description = "Ubuntu 24.04 LTS"
  type        = string
  default     = "24.04"
}

