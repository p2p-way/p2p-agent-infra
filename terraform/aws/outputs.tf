# Control center URLs
output "control_center_urls" {
  description = "Control center URLs"
  value       = (var.cc_create || var.agent_create) && length(local.agent_cc_hosts) > 0 ? local.agent_cc_hosts : null
}

# SSH private key - Agent
output "instance_private_key" {
  description = "Agent instance SSH private key"
  value       = module.ssh_keys.instance_private_key
  sensitive   = true
}

# SSH public key - Agent
output "instance_public_key" {
  description = "Agent instance SSH public key"
  value       = module.ssh_keys.instance_public_key
}

# SSH private key - Repository
output "repository_private_key" {
  description = "Repository SSH private key"
  value       = module.ssh_keys.repository_private_key
  sensitive   = true
}

# SSH public key - Repository
output "repository_public_key" {
  description = "Repository SSH public key"
  value       = module.ssh_keys.repository_public_key
}
