# Copyright 2026 Google LLC
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

# --- State refactoring mappings from legacy monolithic module to flattened architecture ---

# Source Repository
moved {
  from = module.creative_studio_platform.google_cloudbuildv2_repository.source_repo
  to   = google_cloudbuildv2_repository.source_repo
}

# Firebase Project and Hosting Site
moved {
  from = module.creative_studio_platform.google_firebase_project.default
  to   = google_firebase_project.default
}

moved {
  from = module.creative_studio_platform.module.frontend_service.google_firebase_hosting_site.this
  to   = google_firebase_hosting_site.frontend
}

# Storage Bucket and Reader SA
moved {
  from = module.creative_studio_platform.google_storage_bucket.genmedia
  to   = google_storage_bucket.genmedia
}

moved {
  from = module.creative_studio_platform.google_service_account.bucket_reader_sa
  to   = google_service_account.bucket_reader_sa
}

moved {
  from = module.creative_studio_platform.google_storage_bucket_iam_member.bucket_viewer_binding
  to   = google_storage_bucket_iam_member.bucket_viewer_binding
}

moved {
  from = module.creative_studio_platform.google_storage_bucket_iam_member.bucket_creator_binding
  to   = google_storage_bucket_iam_member.object_creator_binding
}

# Secret Manager Secrets
moved {
  from = module.creative_studio_platform.module.backend_secrets.google_secret_manager_secret.this["GOOGLE_TOKEN_AUDIENCE"]
  to   = google_secret_manager_secret.app_secrets["GOOGLE_TOKEN_AUDIENCE"]
}

moved {
  from = module.creative_studio_platform.module.frontend_secrets.google_secret_manager_secret.this["FIREBASE_API_KEY"]
  to   = google_secret_manager_secret.app_secrets["FIREBASE_API_KEY"]
}

moved {
  from = module.creative_studio_platform.module.frontend_secrets.google_secret_manager_secret.this["FIREBASE_APP_ID"]
  to   = google_secret_manager_secret.app_secrets["FIREBASE_APP_ID"]
}

moved {
  from = module.creative_studio_platform.module.frontend_secrets.google_secret_manager_secret.this["FIREBASE_AUTH_DOMAIN"]
  to   = google_secret_manager_secret.app_secrets["FIREBASE_AUTH_DOMAIN"]
}

moved {
  from = module.creative_studio_platform.module.frontend_secrets.google_secret_manager_secret.this["FIREBASE_MEASUREMENT_ID"]
  to   = google_secret_manager_secret.app_secrets["FIREBASE_MEASUREMENT_ID"]
}

moved {
  from = module.creative_studio_platform.module.frontend_secrets.google_secret_manager_secret.this["FIREBASE_MESSAGING_SENDER_ID"]
  to   = google_secret_manager_secret.app_secrets["FIREBASE_MESSAGING_SENDER_ID"]
}

moved {
  from = module.creative_studio_platform.module.frontend_secrets.google_secret_manager_secret.this["FIREBASE_PROJECT_ID"]
  to   = google_secret_manager_secret.app_secrets["FIREBASE_PROJECT_ID"]
}

moved {
  from = module.creative_studio_platform.module.frontend_secrets.google_secret_manager_secret.this["FIREBASE_STORAGE_BUCKET"]
  to   = google_secret_manager_secret.app_secrets["FIREBASE_STORAGE_BUCKET"]
}

moved {
  from = module.creative_studio_platform.module.frontend_secrets.google_secret_manager_secret.this["GOOGLE_CLIENT_ID"]
  to   = google_secret_manager_secret.app_secrets["GOOGLE_CLIENT_ID"]
}

# Import existing Secret Manager versions (version 1) so Terraform does not overwrite them with placeholders
import {
  id = "projects/873826167956/secrets/GOOGLE_TOKEN_AUDIENCE/versions/1"
  to = google_secret_manager_secret_version.app_secrets_placeholder["GOOGLE_TOKEN_AUDIENCE"]
}

import {
  id = "projects/873826167956/secrets/FIREBASE_API_KEY/versions/1"
  to = google_secret_manager_secret_version.app_secrets_placeholder["FIREBASE_API_KEY"]
}

import {
  id = "projects/873826167956/secrets/FIREBASE_APP_ID/versions/1"
  to = google_secret_manager_secret_version.app_secrets_placeholder["FIREBASE_APP_ID"]
}

import {
  id = "projects/873826167956/secrets/FIREBASE_AUTH_DOMAIN/versions/1"
  to = google_secret_manager_secret_version.app_secrets_placeholder["FIREBASE_AUTH_DOMAIN"]
}

import {
  id = "projects/873826167956/secrets/FIREBASE_MEASUREMENT_ID/versions/1"
  to = google_secret_manager_secret_version.app_secrets_placeholder["FIREBASE_MEASUREMENT_ID"]
}

import {
  id = "projects/873826167956/secrets/FIREBASE_MESSAGING_SENDER_ID/versions/1"
  to = google_secret_manager_secret_version.app_secrets_placeholder["FIREBASE_MESSAGING_SENDER_ID"]
}

import {
  id = "projects/873826167956/secrets/FIREBASE_PROJECT_ID/versions/1"
  to = google_secret_manager_secret_version.app_secrets_placeholder["FIREBASE_PROJECT_ID"]
}

import {
  id = "projects/873826167956/secrets/FIREBASE_STORAGE_BUCKET/versions/1"
  to = google_secret_manager_secret_version.app_secrets_placeholder["FIREBASE_STORAGE_BUCKET"]
}

import {
  id = "projects/873826167956/secrets/GOOGLE_CLIENT_ID/versions/1"
  to = google_secret_manager_secret_version.app_secrets_placeholder["GOOGLE_CLIENT_ID"]
}

# Import existing Database Password secret and version
import {
  id = "projects/tra-com-creative-studio/secrets/creative-studio-db-password"
  to = module.database.google_secret_manager_secret.db_secret
}

import {
  id = "projects/873826167956/secrets/creative-studio-db-password/versions/1"
  to = module.database.google_secret_manager_secret_version.db_secret_version
}

# Database (PostgreSQL)
moved {
  from = module.creative_studio_platform.module.postgresql.random_id.db_name_suffix
  to   = module.database.random_id.db_name_suffix
}

moved {
  from = module.creative_studio_platform.module.postgresql.google_sql_database_instance.default
  to   = module.database.google_sql_database_instance.default
}

moved {
  from = module.creative_studio_platform.module.postgresql.google_sql_database.default
  to   = module.database.google_sql_database.default
}

moved {
  from = module.creative_studio_platform.module.postgresql.google_sql_user.default
  to   = module.database.google_sql_user.app_user
}

# Artifact Registry
moved {
  from = module.creative_studio_platform.module.backend_service.google_artifact_registry_repository.repo
  to   = module.artifact.google_artifact_registry_repository.cstudio_repo
}

# Compute (Cloud Run & Runtime SA)
moved {
  from = module.creative_studio_platform.module.backend_service.google_cloud_run_v2_service.this
  to   = module.compute.google_cloud_run_v2_service.backend
}

moved {
  from = module.creative_studio_platform.module.backend_service.google_service_account.run_sa
  to   = module.compute.google_service_account.run_sa
}

moved {
  from = module.creative_studio_platform.module.backend_service.google_service_account_iam_member.run_sa_act_as_self
  to   = module.compute.google_service_account_iam_member.run_sa_act_as_self
}

moved {
  from = module.creative_studio_platform.module.backend_service.google_project_iam_member.aiplatform_user_binding
  to   = module.compute.google_project_iam_member.run_sa_project_bindings["roles/aiplatform.user"]
}

moved {
  from = module.creative_studio_platform.module.backend_service.google_project_iam_member.cloudsql_client
  to   = module.compute.google_project_iam_member.run_sa_project_bindings["roles/cloudsql.client"]
}

moved {
  from = module.creative_studio_platform.module.backend_service.google_project_iam_member.firestore_developer_binding
  to   = module.compute.google_project_iam_member.run_sa_project_bindings["roles/firebase.developAdmin"]
}

moved {
  from = module.creative_studio_platform.module.backend_service.google_project_iam_member.sa_token_creator_binding
  to   = module.compute.google_project_iam_member.run_sa_project_bindings["roles/iam.serviceAccountTokenCreator"]
}

moved {
  from = module.creative_studio_platform.module.backend_service.google_project_iam_member.storage_object_admin_binding
  to   = module.compute.google_project_iam_member.run_sa_project_bindings["roles/storage.objectAdmin"]
}

moved {
  from = module.creative_studio_platform.module.backend_service.google_project_iam_member.workflows_editor
  to   = module.compute.google_project_iam_member.run_sa_project_bindings["roles/workflows.editor"]
}

moved {
  from = module.creative_studio_platform.module.backend_service.google_project_iam_member.workflows_invoker
  to   = module.compute.google_project_iam_member.run_sa_project_bindings["roles/workflows.invoker"]
}

# CI/CD (Cloud Build Triggers & Trigger SA)
moved {
  from = module.creative_studio_platform.module.backend_service.google_service_account.trigger_sa
  to   = google_service_account.trigger_sa
}

moved {
  from = module.creative_studio_platform.module.backend_service.google_service_account_iam_member.run_sa_user_binding
  to   = google_service_account_iam_member.backend_sa_user
}

moved {
  from = module.creative_studio_platform.module.backend_service.google_project_iam_member.logging_writer_binding
  to   = google_project_iam_member.logging_writer
}

moved {
  from = module.creative_studio_platform.module.backend_service.google_cloudbuild_trigger.this
  to   = google_cloudbuild_trigger.backend_trigger
}

moved {
  from = module.creative_studio_platform.module.frontend_service.google_cloudbuild_trigger.this
  to   = google_cloudbuild_trigger.frontend_trigger
}

# --- Legacy V1 IAM bindings & secondary SA detached from state (destroy = false) ---

removed {
  from = module.creative_studio_platform.module.backend_secrets.google_secret_manager_secret_iam_member.accessor
  lifecycle {
    destroy = false
  }
}

removed {
  from = module.creative_studio_platform.module.frontend_secrets.google_secret_manager_secret_iam_member.accessor
  lifecycle {
    destroy = false
  }
}

removed {
  from = module.creative_studio_platform.module.backend_service.google_artifact_registry_repository_iam_member.ar_writer_binding
  lifecycle {
    destroy = false
  }
}

removed {
  from = module.creative_studio_platform.module.backend_service.google_cloud_run_v2_service_iam_member.run_developer_binding
  lifecycle {
    destroy = false
  }
}

removed {
  from = module.creative_studio_platform.module.backend_service.google_secret_manager_secret_iam_member.db_password_access
  lifecycle {
    destroy = false
  }
}

removed {
  from = module.creative_studio_platform.google_cloud_run_v2_service_iam_member.fe_trigger_can_view_backend
  lifecycle {
    destroy = false
  }
}

removed {
  from = module.creative_studio_platform.module.frontend_service.google_project_iam_member.firebase_admin
  lifecycle {
    destroy = false
  }
}

removed {
  from = module.creative_studio_platform.module.frontend_service.google_project_iam_member.logging_writer
  lifecycle {
    destroy = false
  }
}

removed {
  from = module.creative_studio_platform.module.frontend_service.google_service_account.trigger_sa
  lifecycle {
    destroy = false
  }
}
