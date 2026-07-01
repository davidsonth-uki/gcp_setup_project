/*
Authoritative for a given role.
Updates the IAM policy to grant a role to a list of members.
Other roles within the IAM policy for the project are preserved.

resource "google_project_iam_member" "owners" {
  project = google_project.this.project_id
  role    = "roles/owner"
  for_each = toset(var.owners)
  #member = each.value
  member = "user:${each.value}"
}
*/

/*
Authoritative for a given role.
Updates the IAM policy to grant a role to a list of members.
Other roles within the IAM policy for the project are preserved.

Manages all members for a role
Declarative - replaces the entire role's member list
Better for defining complete role membership
Risk of removing members not in your config
Good for: "These are the ONLY editors"
*/
resource "google_project_iam_binding" "this" {
  for_each = var.iam_bindings

  project = google_project.this.project_id
  role    = each.key
  members = each.value
  #[for member in each.value : "user:${member}"]

  depends_on = [google_project_service.this]
}
