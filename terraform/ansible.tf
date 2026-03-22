#
# ANSIBLE INVENTORY RESOURCE
#
resource "local_file" "inventory" {
    filename    = "${path.module}/../ansible/inventory.ini"
    content     = templatefile("${path.module}/../ansible/inventory.tmpl", 
    {
        vm_ip    = azurerm_linux_virtual_machine.vm.public_ip_address
        ssh_key  = local_file.ssh_private_key.filename
        acr_name = azurerm_container_registry.acr.name
    })
}
