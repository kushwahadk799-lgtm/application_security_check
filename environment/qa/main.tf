module "azurerm_resource_group" {
  source          = "../../child_module/azurerm_resource_group"
  resource_groups = var.resource_groups
}

module "azurerm_pip" {
  source     = "../../child_module/azurerm_pip"
  public_ip  = var.public_ip
  depends_on = [module.azurerm_resource_group]
}

module "azurerm_virtual_network" {
  source           = "../../child_module/azurerm_virtual_network"
  virtual_networks = var.virtual_networks
  depends_on       = [module.azurerm_resource_group]
}

module "azurerm_subnet" {
  source     = "../../child_module/azurerm_subnet"
  subnets    = var.subnets
  depends_on = [module.azurerm_virtual_network]
}

module "azurerm_nsg" {
  source     = "../../child_module/azurerm_nsg"
  nsg        = var.nsg
  depends_on = [module.azurerm_resource_group]
}

module "azurerm_nsg_association" {
  source          = "../../child_module/azurerm_nsg_association"
  nsg_association = var.nsg_association
  depends_on      = [module.azurerm_nsg, module.azurerm_subnet]
}

module "azurerm_nic" {
  source     = "../../child_module/azurerm_nic"
  nic        = var.nic
  depends_on = [module.azurerm_resource_group, module.azurerm_subnet, module.azurerm_pip]
}

module "azurerm_linux_vm" {
  source     = "../../child_module/azurerm_linux_vm"
  linux_vm   = var.linux_vm
  depends_on = [module.azurerm_resource_group, module.azurerm_nic]
}


