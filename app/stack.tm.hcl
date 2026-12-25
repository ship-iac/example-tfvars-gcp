stack {
  name  = "app"
  id    = "example-tfvars-gcp-app"
  tags  = ["env/dev", "env/prod"]
  after = ["/network"]
}
