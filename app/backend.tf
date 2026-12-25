# TERRAMATE: GENERATED AUTOMATICALLY DO NOT EDIT

terraform {
  backend "gcs" {
    bucket = "example-state-${var.env}"
    prefix = "app"
  }
}
