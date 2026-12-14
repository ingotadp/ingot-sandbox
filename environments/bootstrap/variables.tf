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
  description = "Container image URI deployed to the baseline sandbox preview service."
  type        = string
  default     = "us-docker.pkg.dev/cloudrun/container/hello"
}
