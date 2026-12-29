# A module that creates nothing in any cloud: one value kept in the state.
# Used to try a terraform step; not part of any mission.

variable "note" {
  type        = string
  description = "A short text kept in the state."
  default     = "hello"
}

resource "terraform_data" "note" {
  input = var.note
}

output "note" {
  description = "The text as the state holds it."
  value       = terraform_data.note.output
}
