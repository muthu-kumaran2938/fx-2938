data "aws_ami" "al2" {
  most_recent = true

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }

  owners = ["amazon"]
}
resource "aws_instance" "this" {
  ami                         = data.aws_ami.al2.id
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = [var.sg_id]
  # 🔥 No key_name (no SSH key)
  # key_name = null  # <- optional if you want to explicitly set it

  iam_instance_profile = var.iam_instance_profile
  tags = {
    Name = "${var.env}-${var.name}"
  }
}
