terraform {
  required_version = "= 1.17.3"
}

variable "student_name" {
  description = "Short label used to demonstrate Terraform inputs"
  type        = string
  default     = "student"
  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{1,15}$", var.student_name))
    error_message = "Use 2–16 lowercase letters, digits, or hyphens, starting with a letter."
  }
}

locals {
  lesson_message = "Hello, ${var.student_name}. Terraform can plan this change without an AWS provider."
}

resource "terraform_data" "lesson" {
  input = local.lesson_message
}

output "lesson_message" {
  description = "Value stored by the built-in terraform_data resource"
  value       = terraform_data.lesson.output
}
