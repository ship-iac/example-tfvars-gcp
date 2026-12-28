locals {
  replicas = {
    dev  = 2
    prod = 3
  }
}

resource "google_storage_bucket_object" "app" {
  bucket  = "shipmate-example-${var.env}-${var.project_number}"
  name    = "tfvars/app.txt"
  content = "replicas = ${local.replicas[var.env]}"
}
