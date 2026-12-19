data "aws_availability_zones" "available" {
  state = "available"
}
output "available_az_names" { value = data.aws_availability_zones.available.names }