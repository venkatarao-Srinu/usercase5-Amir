resource "aws_apigatewayv2_api" "http_api" {
  name          = "lambda-container-api"
  protocol_type = "HTTP"
}