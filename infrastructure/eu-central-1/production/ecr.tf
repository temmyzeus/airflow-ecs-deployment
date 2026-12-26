resource "aws_ecr_repository" "airflow" {
  name                 = "data-platform/airflow"
  image_tag_mutability = "IMMUTABLE_WITH_EXCLUSION"
  force_delete         = false

  image_scanning_configuration {
    scan_on_push = true
  }

  image_tag_mutability_exclusion_filter {
    filter      = "debug-*"
    filter_type = "WILDCARD"
  }

  tags = {
    application = "airflow"
  }
}
