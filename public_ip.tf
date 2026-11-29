resource "azurerm_public_ip" "bastion_ip" {
  name                = "bastion_ip-projectA-dev-uks-001"
  location            = modules.resource_group.this.location
  resource_group_name = modules.resource_group.this.name
  allocation_method   = "Static"
  sku                 = "Standard"
}

