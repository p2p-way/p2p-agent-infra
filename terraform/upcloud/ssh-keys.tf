# Locals
locals {
  create_agent_ssh_key      = var.agent_create && length(var.public_keys) == 0 ? true : false
  keys                      = local.create_agent_ssh_key ? try(split(",", module.ssh_keys.instance_public_key), []) : compact(var.public_keys)
  create_repository_ssh_key = var.agent_create && var.agent_repository_ssh_key == null ? true : false
  agent_repository_ssh_key  = local.create_repository_ssh_key ? base64encode(try(module.ssh_keys.repository_private_key, "")) : var.agent_repository_ssh_key
}

# SSH keys
module "ssh_keys" {
  source = abspath("${path.root}/../common/modules/ssh_keys")

  create_agent_ssh_key      = local.create_agent_ssh_key
  create_repository_ssh_key = local.create_repository_ssh_key
}
