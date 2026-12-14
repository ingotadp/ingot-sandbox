variable "project_id" {
  description = "The target Google Cloud project ID hosting IngotADP sandbox environments."
  type        = string
}

variable "region" {
  description = "The default Google Cloud region."
  type        = string
  default     = "europe-west2"
}

variable "container_image" {
  description = "Immutable container image URI deployed to the baseline sandbox preview service."
  type        = string
  default     = "europe-west2-docker.pkg.dev/ingotadp-core/ingot-artifacts/ingot-ref@sha256:c518686e479533e5a093e6cf4b28999a0caf5418f4fcce8c8ec818830ff17982"
}
