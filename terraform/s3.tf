resource "aws_s3_bucket" "app_images" {
  bucket = var.bucket_name

  tags = {
    Name        = "App images bucket"
    Environment = "Teste"
}
}

resource "aws_s3_object" "app_images" {
  bucket = aws_s3_bucket.app_images.bucket
  for_each = fileset(var.source_folder, "**")
  key    = "images/${each.key}"
  source = "${var.source_folder}/${each.key}"
}
