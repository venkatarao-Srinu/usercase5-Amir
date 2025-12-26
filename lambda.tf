resource "aws_lambda_function" "container_lambda" {
  function_name = "hello-container-lambda"
  role          = aws_iam_role.lambda_role.arn
  package_type  = "Image"
  image_uri     = "${aws_ecr_repository.lambda_repo.repository_url}:latest"
  memory_size   = 512
  timeout       = 10
}