terraform {
  required_providers { aws = { source = "hashicorp/aws", version = "~> 5.0" } }
}
provider "aws" { region = var.aws_region }
variable "aws_region" { default = "me-central-1" }
variable "instance_type" { default = "t3.micro" }
variable "key_name" { description = "Existing EC2 key pair name" }
variable "my_ip" { description = "Your public IP in CIDR form, e.g. 1.2.3.4/32" }
resource "aws_security_group" "web" {
  name = "devops-stack-sg"
  ingress { from_port = 22, to_port = 22, protocol = "tcp", cidr_blocks = [var.my_ip] }
  ingress { from_port = 80, to_port = 80, protocol = "tcp", cidr_blocks = ["0.0.0.0/0"] }
  egress { from_port = 0, to_port = 0, protocol = "-1", cidr_blocks = ["0.0.0.0/0"] }
}
resource "aws_instance" "web" {
  ami = "ami-0c7217cdde317cfec"
  instance_type = var.instance_type
  key_name = var.key_name
  vpc_security_group_ids = [aws_security_group.web.id]
  tags = { Name = "devops-production-stack" }
}
output "public_ip" { value = aws_instance.web.public_ip }
