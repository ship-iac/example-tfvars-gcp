resource "google_storage_bucket_object" "app" {
  bucket  = "example-objects"
  name    = "${var.env}/app.txt"
  content = "app"
}
