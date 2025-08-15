variable "ami_id" {
  description = "AMI ID"
  type        = string
  default     = "ami-0ad253013fad0a42a"
}

variable "instance_type" {
  default = "t2.micro"
}

variable "tags" {
  type    = map(string)
  default = {
    Name = "HelloWorld"
  }
}
