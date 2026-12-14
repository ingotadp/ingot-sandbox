variable "project_id" {
  description = "The Google Cloud project ID hosting ephemeral preview workloads."
  type        = string
}

variable "region" {
  description = "The Google Cloud region for Cloud Run preview services."
  type        = string
  default     = "europe-west2"
}

variable "environment_name" {
  description = "Identifier for the isolated preview environment (e.g., pr-42 or baseline)."
  type        = string
  default     = "baseline"
}

variable "container_image" {
  description = "Immutable container image URI to deploy into the ephemeral preview environment."
  type        = string
  default     = "europe-west2-docker.pkg.dev/ingotadp-core/ingot-artifacts/ingot-ref@sha256:c518686e479533e5a093e6cf4b28999a0caf5418f4fcce8c8ec818830ff17982"
}

variable "runtime_service_account" {
  description = "Service account email assigned to the Cloud Run preview revision."
  type        = string
  default     = "ingot-sandbox-runner@ingotadp-core.iam.gserviceaccount.com"
}

variable "ttl_hours" {
  description = "Time-to-live in hours used by the automated sandbox cleanup workflow."
  type        = number
  default     = 24
}
