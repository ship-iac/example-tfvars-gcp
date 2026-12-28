locals {
  replicas = {
    dev  = 1
    prod = 2
  }
}

resource "google_storage_bucket_object" "app" {
  bucket  = "shipmate-example-${var.env}-${var.project_number}"
  name    = "tfvars/app.txt"
  content = "replicas = ${local.replicas[var.env]}"
}
