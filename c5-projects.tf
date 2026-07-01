# Generate random suffix for project ID
resource "random_id" "project_suffix" {
  byte_length = 3  # 3 bytes = 24 bits, base32 encoded = 5 characters
}

output "randi" {
  value = random_id.project_suffix.hex
}

resource "random_string" "random" {
  length           = 5
  upper            = false
  special          = false
}

output "rando" {
  value = random_string.random.id
}

resource "google_project" "this" {
	name = var.project_name
	project_id = "${var.project_id_prefix}-${random_string.random.id}"
	folder_id = local.folder_id
	billing_account = var.billing_account
	deletion_policy       = "DELETE"
}

output "project_id" {
  description = "The project ID"
  value = google_project.this.project_id
}
/*
locals {
  project_id = google_project.this.project_id
}
*/
