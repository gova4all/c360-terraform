resource "aws_mwaa_environment" "c360_mwaa" {
  name              = "c360-mwaa"
  airflow_version   = "2.7.2"
  environment_class = "mw1.small"

  network_configuration {
    subnet_ids         = [aws_subnet.private_subnet.id]
    security_group_ids = [aws_security_group.ec2_sg.id]
  }

  dag_s3_path = "dags"
  source_bucket_arn = "arn:aws:s3:::replace-with-your-bucket"
  execution_role_arn = aws_iam_role.ec2_role.arn
}