resource "azurerm_container_app_environment" "containerapp_envs" {
  for_each = var.cae_configs

  name                = try(each.value.name, "teleios-cae-${each.key}")
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  # Subnet configured using this top-level argument
  infrastructure_subnet_id = try(each.value.infrastructure_subnet_id, null)

  # Logs configured using these top-level arguments
  log_analytics_workspace_id = try(each.value.log_analytics_workspace_id, null)

  tags = try(each.value.tags, {})
}
