data "google_project" "project" {
  project_id = var.project_id
}

locals {
  backend_service_name = "cstudio-be"

  # Cloud Run's deterministic URL: https://<service>-<project_number>.<region>.run.app
  # Built from plan-time values because module.compute.service_uri cannot be fed back
  # into the same module's env vars without a dependency cycle.
  backend_url = "https://${local.backend_service_name}-${data.google_project.project.number}.${var.region}.run.app"
}