resource "aws_s3_bucket" "remote_s3" {
  bucket = "uzair-tf-state-bucket"

  tags = {
    Name = "uzair-tf-state-bucket"
  }
}