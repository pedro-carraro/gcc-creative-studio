# Cloud Scheduler jobs to set minScale=1 during business hours (07:00-19:00 BRT, Mon-Fri)
# and minScale=0 outside business hours, avoiding 24x7 idle instance billing.

resource "google_service_account" "scheduler_sa" {
  account_id   = "${var.resource_prefix}-${var.environment}-scheduler"
  display_name = "SA for Cloud Run Scaling Scheduler (${var.environment})"
}

resource "google_cloud_run_v2_service_iam_member" "scheduler_run_developer" {
  project  = var.project_id
  location = module.compute.service_location
  name     = module.compute.service_name
  role     = "roles/run.developer"
  member   = "serviceAccount:${google_service_account.scheduler_sa.email}"
}

resource "google_service_account_iam_member" "scheduler_act_as_run_sa" {
  service_account_id = module.compute.service_account_name
  role               = "roles/iam.serviceAccountUser"
  member             = "serviceAccount:${google_service_account.scheduler_sa.email}"
}

resource "google_cloud_scheduler_job" "cstudio_be_scale_up" {
  name        = "${module.compute.service_name}-scale-up"
  description = "Set minInstanceCount=1 for ${module.compute.service_name} at 07:00 BRT (Mon-Fri)"
  schedule    = "0 7 * * 1-5"
  time_zone   = "America/Sao_Paulo"
  region      = var.region

  http_target {
    http_method = "PATCH"
    uri         = "https://run.googleapis.com/v2/projects/${var.project_id}/locations/${module.compute.service_location}/services/${module.compute.service_name}?updateMask=template.scaling.minInstanceCount"

    headers = {
      "Content-Type" = "application/json"
    }

    body = base64encode(jsonencode({
      template = {
        scaling = {
          minInstanceCount = 1
        }
      }
    }))

    oauth_token {
      service_account_email = google_service_account.scheduler_sa.email
      scope                 = "https://www.googleapis.com/auth/cloud-platform"
    }
  }

  depends_on = [
    google_project_service.apis,
    google_cloud_run_v2_service_iam_member.scheduler_run_developer,
    google_service_account_iam_member.scheduler_act_as_run_sa,
  ]
}

resource "google_cloud_scheduler_job" "cstudio_be_scale_down" {
  name        = "${module.compute.service_name}-scale-down"
  description = "Set minInstanceCount=0 for ${module.compute.service_name} at 19:00 BRT (Mon-Fri)"
  schedule    = "0 19 * * 1-5"
  time_zone   = "America/Sao_Paulo"
  region      = var.region

  http_target {
    http_method = "PATCH"
    uri         = "https://run.googleapis.com/v2/projects/${var.project_id}/locations/${module.compute.service_location}/services/${module.compute.service_name}?updateMask=template.scaling.minInstanceCount"

    headers = {
      "Content-Type" = "application/json"
    }

    body = base64encode(jsonencode({
      template = {
        scaling = {
          minInstanceCount = 0
        }
      }
    }))

    oauth_token {
      service_account_email = google_service_account.scheduler_sa.email
      scope                 = "https://www.googleapis.com/auth/cloud-platform"
    }
  }

  depends_on = [
    google_project_service.apis,
    google_cloud_run_v2_service_iam_member.scheduler_run_developer,
    google_service_account_iam_member.scheduler_act_as_run_sa,
  ]
}
