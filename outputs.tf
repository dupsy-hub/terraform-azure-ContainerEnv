output "cae_ids" {
  description = "Map of container app environment keys to their resource IDs"
  value = {
    for cae_key, cae_res in azurerm_container_app_environment.cae :
    cae_key => cae_res.id
  }
}

output "cae_names" {
  description = "Map of container app environment keys to their names"
  value = {
    for cae_key, cae_res in azurerm_container_app_environment.cae :
    cae_key => cae_res.name
  }
}

output "cae_objects" {
  description = "Full map of created Container App Environment resources"
  value       = azurerm_container_app_environment.cae
}
