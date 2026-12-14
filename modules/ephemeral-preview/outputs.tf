output "service_name" {
  description = "The Cloud Run v2 service name for the preview environment."
  value       = google_cloud_run_v2_service.preview.name
}

output "service_uri" {
  description = "The HTTPS endpoint URI of the preview environment."
  value       = google_cloud_run_v2_service.preview.uri
}
