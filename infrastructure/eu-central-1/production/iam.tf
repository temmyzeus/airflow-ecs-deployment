resource "aws_iam_role" "gh_actions_workflow_role" {
  name        = "gh-actions-airflow-deployment-role"
  description = "IAM role for the GitHub Actions workflow to assume for the Airflow ECS Deployment"
  path        = local.iam_path
  assume_role_policy = jsonencode(
    {
      "Version" : "2012-10-17",
      "Statement" : [
        {
          "Effect" : "Allow",
          "Principal" : {
            "Federated" : aws_iam_openid_connect_provider.github_idp.arn
          },
          "Action" : "sts:AssumeRoleWithWebIdentity",
          "Condition" : {
            "StringEquals" : {
              "token.actions.githubusercontent.com:aud" : "sts.amazonaws.com",
              "token.actions.githubusercontent.com:sub" : var.airflow_github_repo_ref
            }
          }
        }
      ]
    }
  )
}
