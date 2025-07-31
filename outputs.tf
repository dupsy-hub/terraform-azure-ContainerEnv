output "containerapp_envs_ids" {
  description = "Map of container app environment keys to their resource IDs"
  value = {
    for containerapp_env_key, containerapp_env_res in azurerm_container_app_environment.containerapp_envs :
    containerapp_env_key => containerapp_env_res.id
  }
}

output "containerapp_envs_names" {
  description = "Map of container app environment keys to their names"
  value = {
    for containerapp_env_key, containerapp_env_res in azurerm_container_app_environment.containerapp_envs :
    containerapp_env_key => containerapp_env_res.name
  }
}

output "containerapp_envs_objects" {
  description = "Full map of created Container App Environment resources"
  value       = azurerm_container_app_environment.containerapp_envs
}
