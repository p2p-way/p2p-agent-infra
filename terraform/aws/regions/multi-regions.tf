# Multiple regions
module "multi-regions" {
  source = "./modules/agent"

  # Exclude non operational regions
  for_each = setsubtract(try(data.aws_regions.multi_regions[0].names, []), ["me-central-1", "me-south-1"])

  # All regions
  # for_each = data.aws_regions.multi_regions[0].names

  # Specific regions
  # for_each = toset(["eu-central-1", "eu-south-1"])

  # EU regions
  # for_each = toset(compact([ for region in data.aws_regions.multi_regions[0].names: startswith(region, "eu") ? region: null ]))

  # First 5 regions
  # for_each = toset(slice(sort(data.aws_regions.multi_regions[0].names), 0, 5))

  region                      = each.key
  agent_create                = var.agent_create
  agent_name                  = var.agent_name
  agent_watcher               = var.agent_watcher
  agent_logs                  = var.agent_logs
  agent_metrics               = var.agent_metrics
  agent_logs_retention        = var.agent_logs_retention
  default_tags                = var.default_tags
  cidr_block                  = var.cidr_block
  zones_type                  = var.zones_type
  zones_number                = var.zones_number
  open_ports                  = var.open_ports
  allow_ssh                   = var.allow_ssh
  public_keys                 = local.public_keys
  os_name                     = var.os_name
  instance_type               = var.instance_type
  volume_size                 = var.volume_size
  volume_type                 = var.volume_type
  volume_iops                 = var.volume_iops
  volume_throughput           = var.volume_throughput
  initial_deploy              = var.initial_deploy
  desired_capacity            = var.desired_capacity
  start_time                  = var.start_time
  start_offset                = var.start_offset
  run_duration                = var.run_duration
  time_offset_version         = var.time_offset_version
  agent_cron_schedule         = var.agent_cron_schedule
  agent_commands              = var.agent_commands
  agent_commands_defaults     = var.agent_commands_defaults
  agent_cc_hosts              = local.agent_cc_hosts
  agent_cc_commands           = var.agent_cc_commands
  agent_cc_commands_prefix    = var.agent_cc_commands_prefix
  agent_repository_ssh_key    = local.agent_repository_ssh_key
  watcher_name                = var.watcher_name
  watcher_file                = var.watcher_file
  watcher_runtime             = var.watcher_runtime
  watcher_architecture        = var.watcher_architecture
  watcher_cc_agent_prefix     = var.watcher_cc_agent_prefix
  watcher_cc_scheduler_prefix = var.watcher_cc_scheduler_prefix
  scheduler_name              = var.scheduler_name
  scheduler_expression        = local.scheduler_expression
  radar_url                   = var.radar_url
  radar_url_file              = var.radar_url_file
}

# All regions
data "aws_regions" "multi_regions" {
  count = var.agent_create ? 1 : 0

  # all_regions = true

  # filter {
  #   name   = "opt-in-status"
  #   values = ["opt-in-not-required"] # ["opted-in"]
  # }
}
