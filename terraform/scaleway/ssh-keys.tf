# Locals
locals {
  create_agent_ssh_key      = var.agent_create && length(var.public_keys) == 0 ? true : false
  public_keys               = local.create_agent_ssh_key ? try(split(",", module.ssh_keys.instance_public_key), []) : compact(var.public_keys)
  ssh_keys                  = local.create_agent_ssh_key ? [for keys in scaleway_iam_ssh_key.agent_generated : keys.id] : [for keys in scaleway_iam_ssh_key.agent_passed : keys.id]
  create_repository_ssh_key = var.agent_create && var.agent_repository_ssh_key == null ? true : false
  agent_repository_ssh_key  = local.create_repository_ssh_key ? base64encode(try(module.ssh_keys.repository_private_key, "")) : var.agent_repository_ssh_key
}

# SSH keys
module "ssh_keys" {
  source = abspath("${path.root}/../common/modules/ssh_keys")

  create_agent_ssh_key      = local.create_agent_ssh_key
  create_repository_ssh_key = local.create_repository_ssh_key
}

# SSH key - User passed
resource "scaleway_iam_ssh_key" "agent_passed" {
  for_each = var.agent_create ? toset(compact(var.public_keys)) : []

  name       = "${lower(replace(var.agent_name, " ", "-"))}-${substr(element(split(" ", each.key), 1), -10, -1)}"
  public_key = each.key
  project_id = local.project_id
}

# SSH key - Generated
resource "scaleway_iam_ssh_key" "agent_generated" {
  count = local.create_agent_ssh_key ? 1 : 0

  name       = "${lower(replace(var.agent_name, " ", "-"))}-${substr(element(split(" ", join(" ", local.public_keys)), 1), -10, -1)}"
  public_key = join("", local.public_keys)
  project_id = local.project_id
}
