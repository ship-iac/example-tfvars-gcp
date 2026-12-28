# TERRAMATE: GENERATED AUTOMATICALLY DO NOT EDIT

terraform {
  backend "gcs" {
    bucket = "shipmate-example-${var.env}-state-${var.project_number}"
    prefix = "tfvars/network"
  }
}
