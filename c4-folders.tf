resource "google_folder" "this" {
  display_name = var.folder_name
  parent       = "organizations/${var.org_id}"
  deletion_protection       = false
}

output "folder_name" {
	description = "The friendly name of the folder"
	value = google_folder.this.name
}

output "folder_id" {
	description = "The ID of the folder"
	value = google_folder.this.folder_id
}

locals {
	folder_id = google_folder.this.folder_id
}
