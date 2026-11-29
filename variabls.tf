variable "rescource_group_name" {
  description = "the name of the resource group"
  type        = string
  default     = "rg_projectA_dev_uks_001"

}
variable "virtual_network_name" {
  description = "virtual network name"
  type        = string
  default     = "vnet-projectA-dev-uks-001"

}

variable "Project_name" {
  description = "the name of the project"
}

variable "address_prefixes" {
  type    = list(string)
  default = ["10.0.0.0/24", "10.0.1.0/24"]
}
variable "address_space" {
  type    = set(string)
  default = ["10.0.0.0/16"]

}
variable "location" {
  type    = string
  default = "uk south"

}
variable "linux_vm_subnet_name" {
  type    = string
  default = "Vm_subnet"
}
variable "linux_vm_nic_name" {
  type    = string
  default = "vm_linux_nic_dev_uks_001"

}
variable "admin_ssh_public_key_path" {
  type = string
}

variable "os_disk" {
  type = object({
    caching              = string
    storage_account_type = string
  })

  default = {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }
}

variable "vm_config" {
  type = object({
    name                   = string
    size                   = string
    admin_username         = string
    source_image_reference = map(string)
  })
  default = {
    name           = "vm_linux_dev_uks_001"
    size           = "Standard_B2ms"
    admin_username = "adminuser"
    source_image_reference = {
      publisher = "Canonical"
      offer     = "ubuntu-24_04-lts"
      sku       = "server"
      version   = "latest"
    }
  }

}
variable "example_tuple" {
  type    = tuple([string, number, bool])
  default = ["value", 0, false]
}

variable "storage_account_name" {
  description = "storage account name"
  type = map(object({
    tier        = string
    replication = string
  }))
  default = {
    "stprojectadevuks001" = {
      tier        = "Standard"
      replication = "LRS"
    },
    "stprojectadevuks002" = {
      tier        = "Premium"
      replication = "LRS"
    }
  }
}

variable "is_production" {
  description = "if true, deploy production  tier storage account"
  type        = bool
  default     = true
}

variable "nsg_rules" {
  type = map(object({
    priority                   = number
    direction                  = string
    access                     = string
    protocol                   = string
    source_port_range          = string
    destination_port_range     = string
    source_address_prefix      = string
    destination_address_prefix = string
  }))
  default = {
    "AllowSSH" = {
      priority                   = 100
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "22"
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    }
    "AllowHTTP" = {
      priority                   = 200
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "80"
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    }
  }
}
