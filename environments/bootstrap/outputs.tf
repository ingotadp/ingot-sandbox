output "preview_service_name" {
  description = "The Cloud Run v2 service name for the baseline preview environment."
  value       = module.ephemeral_preview.service_name
}

output "preview_service_uri" {
  description = "The HTTPS endpoint URI of the baseline preview environment."
  value       = module.ephemeral_preview.service_uri
}
