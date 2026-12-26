locals {
  replicas = {
    dev  = 2
    prod = 3
  }
}

resource "google_storage_bucket_object" "app" {
  bucket  = "shipmate-example-${var.env}-160573387800"
  name    = "tfvars/app.txt"
  content = "replicas = ${local.replicas[var.env]}"
}
