output "ec2_public_ip" {
  value = aws_instance.development.public_ip
}
