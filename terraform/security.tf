#
# AZURE VIRTUAL MACHINE
#   Definition of all security resources (Firewall & SSH) required to create a virtual machine in Azure
#

##########################
# Security Group & Rules #
##########################
# Input and output traffic
resource "azurerm_network_security_group" "nsg" {
    name                = "nsg-cp2"
    resource_group_name = azurerm_resource_group.rg.name 
    location            = azurerm_resource_group.rg.location
    security_rule {
        name                       = "SSH"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "22"
        source_address_prefix      = "*"        # Recommendation: change for IP real
        destination_address_prefix = "*"
    }
    security_rule {
        name                       = "HTTPS"
        priority                   = 200
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "443"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
    }
    security_rule {
        name                       = "WEB"
        priority                   = 300
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "80"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
    }
    tags = {
        environment = var.tag_env
        description = "Security Group & Rules (input and output traffic)"
    }
}

# Association NIC - NSG
resource "azurerm_network_interface_security_group_association" "nic_nsg" {
    network_interface_id        = azurerm_network_interface.nic.id
    network_security_group_id   = azurerm_network_security_group.nsg.id
}

############
# SSH Keys #
############
resource "tls_private_key" "ssh_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}
resource "local_file" "ssh_private_key" {
    filename        = "${path.module}/../id_rsa_azure.pem"
    file_permission = "0600"
    content         = tls_private_key.ssh_key.private_key_pem
}
resource "azurerm_ssh_public_key" "ssh" {
    name                = "ssh-cp2"
    resource_group_name = azurerm_resource_group.rg.name
    location            = azurerm_resource_group.rg.location
    public_key          = tls_private_key.ssh_key.public_key_openssh
    tags = {
        environment = var.tag_env
        description = "SSH Keys"
    }
}
