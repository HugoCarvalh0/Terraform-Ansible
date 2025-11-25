variable "aws_region" {
  type    = string
  default = "sa-east-1" # São Paulo
}

variable "instance_type" {
  type    = string
  default = "t2.micro"
}

variable "ssh_public_key_path" {
  type    = string
  default = "~/.ssh/ansible.pub"
}

variable "ssh_private_key_path" {
  type    = string
  default = "~/.ssh/ansible"
}
