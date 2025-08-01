module "containerapp_envs" {
  source = "./modules/containerapp-environment"

  cae_configs = {
    dev = {
      location                   = "westeurope"
      resource_group_name        = "rg-dev"
      log_analytics_workspace_id = module.log_analytics.workspace_id
      tags = {
        environment = "dev"
      }
    },
    staging = {
      name                     = "custom-cae-staging"
      location                 = "eastus"
      resource_group_name      = "rg-staging"
      infrastructure_subnet_id = module.vnet.subnets["apps"].id
      tags = {
        environment = "staging"
      }
    }
  }
}
