#
# VARIABLES (input) to create the infraestructure with prederterminate value
#
variable "tag_env" {
    type = string
    description = "Tag environment"
    default = "cp2"
}

variable "vm_size" {
    type = string
    description = "Virtual machine size"
    default = "Standard_B2als_v2"  # 4GB, 1 CPU
}

variable "vm_user" {
    type = string
    description = "Virtual machine user"
    default = "azureuser"
}

