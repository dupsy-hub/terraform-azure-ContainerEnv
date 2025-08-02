# Azure Container App Environment Terraform Module

This Terraform module provisions one or more **Azure Container App Environments (CAEs)** with support for:

- Automatic or custom naming
- Optional VNet integration
- Optional Log Analytics integration
- Flexible tagging

---

## 📦 Features

-  **Multi-environment support** — deploy multiple CAEs using a single module call via `for_each`
-  **Optional private networking** — integrate each CAE into a subnet using `infrastructure_subnet_id`
-  **Observability-ready** — enable logging by attaching a Log Analytics Workspace
-  **Smart naming** — define custom names or use automatic convention: `teleios-cae-{environment_key}`

---

##  Module Inputs

### `environments`

```h
variable "environments" {
  type = map(object({
    name                        = optional(string)         # Optional custom name (default: "teleios-cae-{key}")
    location                    = string                   # Azure region for the CAE
    resource_group_name         = string                   # Resource group to create the CAE in
    log_analytics_workspace_id  = optional(string)         # Optional Log Analytics Workspace ID
    infrastructure_subnet_id    = optional(string)         # Optional Subnet ID for VNet integration
    tags                        = optional(map(string))    # Optional resource tags
  }))
}
```
## Example usage
```h
module "containerapp_envs" {
  source = "./modules/containerapp-environment"

  environments = {
    dev = {
      location                    = "westeurope"
      resource_group_name         = "rg-dev"
      log_analytics_workspace_id  = module.log_analytics.workspace_id
      tags = {
        environment = "dev"
      }
    },
    staging = {
      name                        = "custom-cae-staging"
      location                    = "eastus"
      resource_group_name         = "rg-staging"
      infrastructure_subnet_id    = module.vnet.subnets["apps"].id
      tags = {
        environment = "staging"
      }
    }
  }
}
```
## Outputs
| Output Name         | Description                                 |
| ------------------- | ------------------------------------------- |
| `environment_ids`   | Map of environment keys to CAE resource IDs |
| `environment_names` | Map of environment keys to CAE names        |
| `environments`      | Full resource objects of all created CAEs   |

## Logic Breakdown
### 1-  Naming Logic
Each Container App Environment will be named as follows:
- If you provide a name, it uses that.
- If you don't, the module automatically names it:
teleios-cae-{environment_key}

This logic is handled using Terraform's try() function:

```h
name = try(each.value.name, "teleios-cae-${each.key}")
```

### 2- Dynamic VNet Configuration
If you supply infrastructure_subnet_id, the CAE is integrated into your VNet using this dynamic block:

```h
dynamic "vnet_configuration" {
  for_each = try(each.value.infrastructure_subnet_id, null) != null ? [1] : []
  content {
    infrastructure_subnet_id = each.value.infrastructure_subnet_id
  }
}
````
This ensures the VNet block is only included when provided, preventing errors from unused config.

### 3. Dynamic Log Analytics Integration
Likewise, if log_analytics_workspace_id is passed, it is used for logging:

```h
dynamic "log_analytics_configuration" {
  for_each = try(each.value.log_analytics_workspace_id, null) != null ? [1] : []
  content {
    customer_id = each.value.log_analytics_workspace_id
  }
}
```
This keeps the CAE lightweight by omitting diagnostics when not needed.

#### Notes
- This module does not create the Log Analytics Workspace or VNet. You must create them separately and pass in their IDs.

- All inputs like location, resource_group_name, and optional subnet/log IDs must be correct and valid..