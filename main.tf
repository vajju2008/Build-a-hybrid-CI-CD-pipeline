# Create the S3 Bucket
resource "aws_s3_bucket" "artifact_registry" {
  bucket = "company-artifact-registry"
}

# Upload the Artifact to the Bucket
resource "aws_s3_object" "frontend_release" {
  bucket = aws_s3_bucket.artifact_registry.id
  key    = "release.tar.gz"
  source = "./release.tar.gz"
}