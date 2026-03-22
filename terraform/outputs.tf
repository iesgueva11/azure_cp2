#
# VARIABLES (output) to create the infraestructure and they will be set during the process
#
#
# VIRTUAL MACHINE
output "vm_hostname" {
  description = "Virtual machine host"
  value       = azurerm_linux_virtual_machine.vm.name
}

output "public_ip_address" {
    description = "Public IP address of the VM"
    value       = azurerm_public_ip.ip.ip_address
}

output "ssh_private_key" {
    description = "SSH private key contento to connect to the VM"
    value       = tls_private_key.ssh_key.private_key_pem
    sensitive   = true  # if it is ON, value will not be displayed on screen.
                        # to access this value, execute the command: terraform output -raw <var_name>
}

# ACR
output "acr_login_server" {
  description = "ACR Login Server"
  value       = azurerm_container_registry.acr.login_server
}

output "acr_admin_user" {
    description = "ACR Admin Username"
    value = azurerm_container_registry.acr.admin_username
}

output "acr_admin_pwd" {
    description = "ACR Admin Password"
    value       = azurerm_container_registry.acr.admin_password
    sensitive   = true
}
