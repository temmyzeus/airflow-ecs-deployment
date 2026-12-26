resource "aws_ecs_cluster" "airflow" {
  name = "airflow-cluster"

  # Monitoring
  setting {
    name  = "containerInsights"
    value = "enhanced"
  }

  tags = {
    "application" = "airflow"
    "repository"  = "${aws_ecr_repository.airflow.arn}"
  }
}
