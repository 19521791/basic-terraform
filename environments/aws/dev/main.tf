module "dev_ec2" {
  source        = "../../../modules/aws/ec2"
  ami_id        = "ami-0ad253013fad0a42a"
  instance_type = "t2.micro"
  tags = {
    Env = "dev"
  }
}

module "static_website" {
  source      = "../../../modules/aws/static_file"
  bucket_name = "douglus-test-cicd"
  tags = {
    Env  = "dev"
    Team = "devops"
  }
}
