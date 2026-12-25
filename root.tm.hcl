# One state bucket per environment, from one block: OpenTofu reads var.env before it opens the backend.
generate_hcl "backend.tf" {
  content {
    terraform {
      backend "gcs" {
        bucket = "shipmate-example-${var.env}-state-160573387800"
        prefix = "tfvars${terramate.stack.path.absolute}"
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
    # shipmate passes no GOOGLE_* variable to a job, so project and region are written out.
    provider "google" {
      project = "project-e3533297-f57e-4825-a0c"
      region  = "us-east1"
    }
  }
}
