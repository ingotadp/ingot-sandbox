resource "google_cloud_run_v2_service" "preview" {
  name                = "ingot-preview-${var.environment_name}"
  location            = var.region
  project             = var.project_id
  deletion_protection = false
  ingress             = "INGRESS_TRAFFIC_INTERNAL_LOAD_BALANCER"

  labels = {
    managed-by  = "ingotadp"
    spoke       = "ingot-sandbox"
    environment = var.environment_name
    ttl-hours   = tostring(var.ttl_hours)
  }

  template {
    service_account = var.runtime_service_account

    scaling {
      min_instance_count = 0
      max_instance_count = 1
    }

    containers {
      image = var.container_image

      resources {
        limits = {
          cpu    = "1"
          memory = "512Mi"
        }
        cpu_idle = true
      }

      env {
        name  = "INGOT_ENVIRONMENT"
        value = var.environment_name
      }
    }
  }
}
