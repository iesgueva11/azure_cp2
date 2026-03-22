#
# AZURE KUBERNETES SERVICE (AKS)
#
resource "azurerm_kubernetes_cluster" "aks" {
    name                = "aks-cp2"
    resource_group_name = azurerm_resource_group.rg.name
    location            = azurerm_resource_group.rg.location
    dns_prefix          = "akscp2"
    sku_tier            = "Standard"

    default_node_pool {                             # Define the machines group (nodes) which will execute the containers
        name           = "default"
        node_count     = 1                          # Minimal
        vm_size        = "Standard_B2s_v2"          # (2 vCPU, 4GB RAM)
        vnet_subnet_id = azurerm_subnet.subnet.id   # Link AKS to VM subnet
    }

    network_profile {
        network_plugin     = "azure"
        service_cidr       = "10.1.0.0/16"          # Different range from VNET ["10.0.0.0/16"]
        dns_service_ip     = "10.1.0.10"            # IP inside of the new range
    }

    identity { type = "SystemAssigned" }

    tags = {
        environment = var.tag_env
        description = "Cluster Kubernetes (AKS)"
    }
    
    depends_on = [ azurerm_subnet.subnet ]
}

resource "azurerm_role_assignment" "aks_to_acr" {
    principal_id         = azurerm_kubernetes_cluster.aks.identity[0].principal_id
    role_definition_name = "AcrPull"    # Read only
    scope                = azurerm_container_registry.acr.id
}
