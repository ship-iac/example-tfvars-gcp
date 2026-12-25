locals {
  replicas = {
    dev  = 1
    prod = 3
  }
}

resource "google_storage_bucket_object" "app" {
  bucket  = "shipmate-example-${var.env}-160573387800"
  name    = "tfvars/app.txt"
  content = "replicas = ${local.replicas[var.env]}"
}

data "google_storage_bucket_object" "probe" {
  bucket = "shipmate-example-prod-state-160573387800"
  name   = "tfvars/network/default.tfstate"
}
