resource "azurerm_network_security_group" "nsg" {
  name                = "linuxvm_projectA_dev_uks_001"
  location            = azurerm_resource_group.rg_projectA_dev_uks_001.location
  resource_group_name = azurerm_resource_group.rg_projectA_dev_uks_001.name

  dynamic "security_rule" {
    for_each = var.nsg_rules
    iterator = rules

    content {
      name                       = rules.key
      priority                   = rules.value.priority
      direction                  = rules.value.direction
      access                     = rules.value.access
      protocol                   = rules.value.protocol
      source_port_range          = rules.value.source_port_range
      destination_port_range     = rules.value.destination_port_range
      source_address_prefix      = rules.value.source_address_prefix
      destination_address_prefix = rules.value.destination_address_prefix
    }
  }

}

