resource "aws_s3_bucket" "bucket" {
  bucket = "vaishnavi-project-storage-bucket"

  tags = {
    Name        = "Terraform-S3"
    Environment = "Dev"
  }
}

resource "aws_s3_bucket_versioning" "versioning" {
  bucket = aws_s3_bucket.bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}