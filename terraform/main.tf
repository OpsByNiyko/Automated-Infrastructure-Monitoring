data "aws_vpc" "default" {
  default = true
}

data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }

  filter {
    name   = "default-for-az"
    values = ["true"]
  }
}

data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name = "name"
    values = [
      "ubuntu/images/hvm-ssd-gp3/ubuntu-noble-${var.ubuntu_version}-amd64-server-*"
    ]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }
}

resource "aws_key_pair" "devops_key" {
  key_name   = "${var.instance_name}-key"
  public_key = file(pathexpand(var.public_key_path))

  tags = {
    Name = "${var.instance_name}-key"
  }
}

resource "aws_security_group" "devops_sg" {
  name        = "${var.instance_name}-sg"
  description = "Security group for DevOps monitoring EC2"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description = "SSH access from permitted IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.ssh_allowed_cidr]
  }

  egress {
    description = "Allow outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.instance_name}-sg"
  }
}

# Deploy to instance

resource "aws_instance" "devops_ec2" {
  # Ubuntu AMI discovered dynamically above.
  ami = data.aws_ami.ubuntu.id

  # Instance configuration.
  instance_type = var.instance_type

  # SSH key pair created above.
  key_name = aws_key_pair.devops_key.key_name

  # Deploy into the selected default subnet.
  subnet_id = data.aws_subnets.default.ids[0]

  # Associate a public IP for SSH access.
  associate_public_ip_address = true

  # Attach security group.
  vpc_security_group_ids = [
    aws_security_group.devops_sg.id
  ]

  # Root storage configuration.
  root_block_device {
    volume_size = 8
    volume_type = "gp3"

    tags = {
      Name = "${var.instance_name}-root-volume"
    }
  }

  # Resource tags.
  tags = {
    Name        = var.instance_name
    Environment = "Development"
    ManagedBy   = "Terraform"
    Project     = "DevOps-Monitoring"
  }

  depends_on = [
    aws_key_pair.devops_key,
    aws_security_group.devops_sg
  ]
}

