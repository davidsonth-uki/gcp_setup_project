variable "region" {
  description = "The default GCP region"
  type        = string
  default     = "europe-west2"
}
variable "org_id" {
  description = "The numeric ID of the Google Cloud Organization."
  type        = string
}
variable "folder_name" {
  description = "Name of the GCP folder"
  type        = string
}
variable "logging_project" {
  description = "Name of the GCP project"
  type        = string
}
variable "log_retention" {
  description = "Number of days to keep logs for"
  type        = number
  default     = 6
}
variable "business_area" {
  description = "Area of the business this project is for"
  type        = string
  default     = "csi"
}
variable "project_name" {
  description = "Name of the GCP project"
  type        = string
}
variable "project_id_prefix" {
  description = "Prefix for the project ID (will have 5-char suffix appended)"
  type        = string
}
variable "billing_account" {
  description = "Billing account to link to"
  type = string
}
variable "owners" {
  description = "List of principals to be assigned the Owner role"
  type = list(string)
}
variable "editors" {
  description = "List of principals to be assigned the Editor role"
  type = list(string)
}
variable "iam_bindings" {
  description = "IAM bindings for the project (role -> list of members)"
  type        = map(list(string))
  default = {}
}
variable "enabled_apis" {
  description = "APIs to enable"
  type = list(string)
}
