resource "aws_key_pair" "my_key" {
  key_name   = var.key_name     # dax-key or custom
  public_key = file("./mykey.pub")
}
