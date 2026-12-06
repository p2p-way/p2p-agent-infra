# SSH key - Agent
resource "tls_private_key" "agent" {
  count = var.create_agent_ssh_key ? 1 : 0

  algorithm = "ED25519"
}

# SSH key - Repository
resource "tls_private_key" "repository" {
  count = var.create_repository_ssh_key ? 1 : 0

  algorithm = "ED25519"
}
