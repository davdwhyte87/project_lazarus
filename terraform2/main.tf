

provider "aws" {
  region = "us-west-2"   # Choose your preferred region
}

resource "aws_s3_bucket" "terraform_state" {
  bucket = "lazarus-tfstate-ramnio299"
  force_destroy = true
}


resource "aws_s3_bucket_versioning" "terraform_state" {
  bucket = aws_s3_bucket.terraform_state.id
  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_dynamodb_table" "terraform_locks" {
  name         = "terraform-locks"
  billing_mode = "PROVISIONED"
  read_capacity  = 5   # within free tier (25 max)
  write_capacity = 5   # within free tier (25 max)
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }

  tags = {
    Name = "terraform-locks"
  }
}

output "s3_bucket_arn" {
  value = aws_s3_bucket.terraform_state.arn
}

output "dynamodb_table_name" {
  value = aws_dynamodb_table.terraform_locks.name
}