# EC2 instance ID
output "instance_id" {
  description = "ID of the deployed EC2 instance."
  value       = aws_instance.devops_ec2.id
}

# EC2 public IP address
output "public_ip" {
  description = "Public IPv4 address of the EC2 instance."
  value       = aws_instance.devops_ec2.public_ip
}

# EC2 public DNS
output "public_dns" {
  description = "Public DNS name of the EC2 instance."
  value       = aws_instance.devops_ec2.public_dns
}

# SSH connection command
output "ssh_connection" {
  description = "Command to connect to the EC2 instance."
  value       = "ssh -i ~/.ssh/id_rsa ubuntu@${aws_instance.devops_ec2.public_ip}"
}

# Ubuntu AMI used
output "ubuntu_ami_id" {
  description = "Ubuntu AMI ID used for deployment."
  value       = data.aws_ami.ubuntu.id
}

# Security group ID
output "security_group_id" {
  description = "ID of the EC2 security group."
  value       = aws_security_group.devops_sg.id
}
