provider "google" {
  project = var.project_id
  region  = var.region
}

module "ephemeral_preview" {
  source = "../../modules/ephemeral-preview"

  project_id       = var.project_id
  region           = var.region
  environment_name = "baseline"
  container_image  = var.container_image
}
