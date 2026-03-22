#
# Provider configuration (AzureRM)
#   Subscription
#   Tenant

# 1. DEFINITION (download plugins)
terraform {
    required_providers {
        azurerm = {
            source  = "hashicorp/azurerm"
            version = "~> 3.0"
        }
    }
}

provider "azurerm" {
    features {}
}

# Resource Group (container for all resources)
resource "azurerm_resource_group" "rg" {
    name     = "rgroup-cp2"
    location = "spaincentral"
    tags = {
        environment = var.tag_env
        description = "Resource Group (container for all resources)"
    }
}
