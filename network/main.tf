locals {
  cidr = {
    dev  = "10.10.0.0/16"
    prod = "10.20.0.0/16"
  }
}

resource "google_storage_bucket_object" "network" {
  bucket  = "shipmate-example-${var.env}-160573387800"
  name    = "tfvars/network.txt"
  content = "cidr = ${local.cidr[var.env]}"
}

data "google_storage_bucket_object" "probe" {
  bucket = "shipmate-example-dev-state-160573387800"
  name   = "tfvars/network/default.tfstate"
}
