resource "azurerm_bastion_host" "bastion" {
  name                = "bastion-projectA-dev-uks-001"
  location            = module.resource_group.resource_group_location
  resource_group_name = module.resource_group.resource_group_name

  ip_configuration {
    name                 = "bastionipconfiguration"
    subnet_id            = azurerm_subnet.bastion.id
    public_ip_address_id = azurerm_public_ip.bastion_ip.id
  }
}