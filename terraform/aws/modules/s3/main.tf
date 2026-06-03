resource "aws_s3_bucket" "app_bucket" {
  bucket = "${var.namespace}-${var.environment}-app-bucket"
  acl    = "private"

  versioning {
    enabled = true
  }

  tags = {
    Name        = "${var.namespace}-${var.environment}-app-bucket"
    Environment = var.environment
  }
}
