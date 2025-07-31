output "environment_ids" {
  description = "Map of environment keys to their resource IDs"
  value = {
    for env, env_res in azurerm_container_app_environment.this :
    env => env_res.id
  }
}

output "environment_names" {
  description = "Map of environment keys to their names"
  value = {
    for env, env_res in azurerm_container_app_environment.this :
    env => env_res.name
  }
}

output "environments" {
  description = "Full map of created Container App Environments"
  value       = azurerm_container_app_environment.this
}
