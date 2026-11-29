resource "azurerm_public_ip" "bastion_ip" {
  name                = "bastion_ip-projectA-dev-uks-001"
  location            = module.resource_group.resource_group_location
  resource_group_name = module.resource_group.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"
}

