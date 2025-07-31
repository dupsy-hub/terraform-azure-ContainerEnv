variable "cae_configs" {
  description = <<EOT
A map of Container App Environments to create. Each key is the environment name (e.g., dev, staging),
and each value is an object with optional subnet and log analytics settings.

Example:
{
  dev = {
    location                   = "westeurope"
    log_analytics_workspace_id = "/subscriptions/.../logAnalyticsWorkspace"
    infrastructure_subnet_id   = "/subscriptions/.../subnets/app"
    tags = {
      owner = "team-dev"
    }
  }
}
EOT
  type = map(object({
    name                        = optional(string)
    location                    = string
    resource_group_name         = string
    log_analytics_workspace_id  = optional(string)
    infrastructure_subnet_id    = optional(string)
    tags                        = optional(map(string))
  }))
}






