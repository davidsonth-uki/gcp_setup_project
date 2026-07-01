resource "google_project_service" "this" {
  for_each = toset(var.enabled_apis)

  project = google_project.this.project_id
  service = each.value

  disable_on_destroy = true
}
