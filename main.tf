resource "azurerm_container_app_environment" "containerapp_envs" {
  for_each = var.cae_configs

  name                = coalesce(each.value.name, "teleios-cae-${each.key}")
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  # Subnet configured using this top-level argument
  infrastructure_subnet_id = lookup(each.value, "infrastructure_subnet_id", null)

  # Logs configured using these top-level arguments
  log_analytics_workspace_id = lookup(each.value, "log_analytics_workspace_id", null)

  tags = lookup(each.value, "tags", {})

}
