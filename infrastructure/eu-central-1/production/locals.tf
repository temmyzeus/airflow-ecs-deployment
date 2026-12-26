locals {
  environment = "production"
  owner       = "data-platform-team"
  iam_path    = "/${local.environment}/data-platform/airflow/"
}
