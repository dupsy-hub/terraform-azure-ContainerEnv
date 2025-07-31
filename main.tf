resource "azurerm_container_app_environment" "this" {
  for_each = var.environments

  name                = try(each.value.name, "teleios-cae-${each.key}")
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  dynamic "vnet_configuration" {
    for_each = try(each.value.infrastructure_subnet_id, null) != null ? [1] : []
    content {
      infrastructure_subnet_id = each.value.infrastructure_subnet_id
    }
  }

  dynamic "log_analytics_configuration" {
    for_each = try(each.value.log_analytics_workspace_id, null) != null ? [1] : []
    content {
      customer_id = each.value.log_analytics_workspace_id
    }
  }

  tags = try(each.value.tags, {})
}
