#
# AZURE VIRTUAL MACHINE (VM Ubuntu)
#

resource "azurerm_linux_virtual_machine" "vm" {
    name = "vm-cp2"
    resource_group_name   = azurerm_resource_group.rg.name
    location              = azurerm_resource_group.rg.location
    network_interface_ids = [azurerm_network_interface.nic.id]
    size                  = var.vm_size
    admin_username        = var.vm_user
    #disable_password_authentication = true
    
    admin_ssh_key {
        username   = var.vm_user
        public_key = azurerm_ssh_public_key.ssh.public_key
    }
    os_disk {
        caching              = "ReadWrite"
        storage_account_type = "Standard_LRS"
    }
    #plan {
    #    name      = "0001-com-ubuntu-server-jammy"
    #    product   = "0001-com-ubuntu-server-jammy"
    #    publisher = "Canonical"  
    #}
    source_image_reference {
        publisher = "Canonical"
        offer     = "0001-com-ubuntu-server-jammy"
        sku       = "22_04-lts"
        version   = "latest"
    }
    tags = {
        environment = var.tag_env
        description = "VM Ubuntu 22_04-lts"
    }
}
