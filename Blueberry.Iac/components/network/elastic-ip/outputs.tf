output "registry" {
  value = {
    id = aws_eip.elastic_ip.id
  }
}
