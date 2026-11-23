# Bucket for the participants' remote state of the current course year.
# Shared resources keep their own state in the bucket without a year (see 01_provider.tf).
resource "aws_s3_bucket" "participants_state" {
  bucket = "bcxp-devops-iac-2026-035384143302-remote-state"

  # Allows tearing down the environment after the course although participants' state files remain.
  force_destroy = true
}

# Versioning allows restoring a participant's state file if it gets corrupted or deleted.
resource "aws_s3_bucket_versioning" "participants_state" {
  bucket = aws_s3_bucket.participants_state.id

  versioning_configuration {
    status = "Enabled"
  }
}

# State files may contain sensitive values, so they must never be public.
resource "aws_s3_bucket_public_access_block" "participants_state" {
  bucket = aws_s3_bucket.participants_state.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
