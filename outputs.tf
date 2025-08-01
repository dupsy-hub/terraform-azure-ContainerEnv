# Output the IDs of each container app environment
output "containerapp_envs_ids" {
  description = "Map of container app environment keys to their resource IDs"
  value = {
    for containerapp_env_key, containerapp_env_res in azurerm_container_app_environment.containerapp_envs :
    containerapp_env_key => containerapp_env_res.id
  }
}

# Output the names of the container app environments
output "containerapp_envs_names" {
  description = "Map of container app environment keys to their names"
  value = {
    for containerapp_env_key, containerapp_env_res in azurerm_container_app_environment.containerapp_envs :
    containerapp_env_key => containerapp_env_res.name
  }
}

# Output the full map of container app environment resources
output "containerapp_envs_objects" {
  description = "Full map of created Container App Environment resources"
  value       = azurerm_container_app_environment.containerapp_envs
}
