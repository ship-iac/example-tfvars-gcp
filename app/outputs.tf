output "replicas" {
  description = "Copies of the application that run."
  value       = local.replicas[var.env]
}
