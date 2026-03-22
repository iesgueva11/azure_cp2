#
# AZURE VIRTUAL MACHINE
#   Definition of all network and connectivity resources required to create a virtual machine in Azure
#

# 1. Virtual Network (to access to the VM)
resource "azurerm_virtual_network" "vnet" {
    name                = "vnet-cp2"
    resource_group_name = azurerm_resource_group.rg.name
    location            = azurerm_resource_group.rg.location
    address_space       = ["10.0.0.0/16"]
    tags = {
        environment = var.tag_env
        description = "Virtual Network (to access to the VM)"
    }
}

# 2. Sub Network
resource "azurerm_subnet" "subnet" {
    name                 = "subnet-cp2"
    resource_group_name  = azurerm_resource_group.rg.name
    virtual_network_name = azurerm_virtual_network.vnet.name
    address_prefixes     = ["10.0.1.0/24"]
}

# 3. IP Public
resource "azurerm_public_ip" "ip" {
    name                = "ip-cp2"
    resource_group_name = azurerm_resource_group.rg.name
    location            = azurerm_resource_group.rg.location
    allocation_method   = "Static"
    sku                 = "Standard"
    tags = {
        environment = var.tag_env
        description = "IP Public"
    }
}

# 4. NIC: Network Interface (connect VM to subnet & IP)
resource "azurerm_network_interface" "nic" {
    name = "nic-cp2"
    resource_group_name = azurerm_resource_group.rg.name
    location            = azurerm_resource_group.rg.location
    ip_configuration {
        name                          = "ip-config"
        subnet_id                     = azurerm_subnet.subnet.id
        public_ip_address_id          = azurerm_public_ip.ip.id
        private_ip_address_allocation = "Dynamic"
    }
    tags = {
        environment = var.tag_env
        description = "NIC: Network Interface (connect VM to subnet & IP)"
    }
}
