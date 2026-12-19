resource "random_id" "suffix" {
  byte_length = 4
}
output "unique_suffix" { value = random_id.suffix.hex }