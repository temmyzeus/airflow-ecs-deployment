variable "airflow_github_repo_ref" {
  type        = string
  nullable    = false
  description = "Github repository reference for the Airflow ECS Deployment repo"
  default     = "repo:temmyzeus/airflow-ecs-deployment:ref:refs/heads/master" # repo:<owner>@<owner_id>/<repo_name>@<repo_id>:ref:refs/heads/branch_name
  validation {
    condition     = substr(var.airflow_github_repo_ref, 0, 5) == "repo:"
    error_message = "Github repo reference must be in the format 'repo:<owner>/<repository_name>:*' "
  }
}
