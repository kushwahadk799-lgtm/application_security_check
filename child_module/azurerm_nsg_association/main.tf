data "azurerm_subnet" "subnet_data_block" {
    for_each = var.nsg_association
  name                 = each.value.subnet_name
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.resource_group_name
}

data "azurerm_network_security_group" "nsg_data_block" {
    for_each = var.nsg_association
  name                = each.value.nsg_name
  resource_group_name = each.value.resource_group_name
}

resource "azurerm_subnet_network_security_group_association" "nsg_association_block" {
    for_each = var.nsg_association
  subnet_id                 = data.azurerm_subnet.subnet_data_block[each.key].id
  network_security_group_id = data.azurerm_network_security_group.nsg_data_block[each.key].id
}