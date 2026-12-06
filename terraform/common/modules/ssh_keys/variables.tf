# Main
variable "create_agent_ssh_key" {
  description = "Whether to create agent ssh key."
  type        = bool
  default     = true
}

variable "create_repository_ssh_key" {
  description = "Whether to create repository ssh key."
  type        = bool
  default     = true
}
