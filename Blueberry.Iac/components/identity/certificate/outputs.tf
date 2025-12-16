output "registry" {
  value = {
    arn = aws_acm_certificate.certificate.arn
  }
}
