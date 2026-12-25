generate_hcl "backend.tf" {
  content {
    terraform {
      backend "gcs" {
        bucket = "example-state-${var.env}"
        prefix = terramate.stack.path.relative
      }
    }
  }
}

generate_hcl "provider.tf" {
  content {
    terraform {
      required_version = ">= 1.13"
      required_providers {
        google = {
          source  = "hashicorp/google"
          version = "~> 8.12"
        }
      }
    }
    provider "google" {
      project = "example"
      region  = "us-east1"
    }
  }
}
