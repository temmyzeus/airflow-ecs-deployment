terraform {
  backend "s3" {
    bucket       = "terraform-state-files-409021554022" # Bucket with versioning enabled
    key          = "production/airflow_ecs_deployment/terraform.tfstate"
    region       = "us-west-2"
    use_lockfile = true
  }
}
