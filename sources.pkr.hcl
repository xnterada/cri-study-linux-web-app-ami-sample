source "amazon-ebs" "web-app" {
  ami_name      = "${local.ami_prefix}-web-app-image-${local.timestamp}"
  instance_type = "t3.micro"
  region        = "ap-northeast-1"
  source_ami_filter {
    filters = {
      name                = "al2023-ami-2023.11*-kernel-6*-x86_64"
      root-device-type    = "ebs"
      virtualization-type = "hvm"
    }
    most_recent = true
    owners      = ["137112412989"] # Amazon
  }
  ssh_username = "ec2-user"
}
