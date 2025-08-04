module "resource_group" {
  source              = "../modules/azurerm_resource_group"
  resource_group_name = "hemurg"
  location            = "Central India"
}

module "virtual_network" {
  depends_on          = [module.resource_group]
  source              = "../modules/azurerm_virtual_network"
  vnet_name           = "hemuvnet"
  location            = "Central India"
  address_space       = ["10.0.0.0/16"]
  resource_group_name = "hemurg"
}

module "frontend_subnet" {
  depends_on          = [module.virtual_network]
  source              = "../modules/azurerm_subnet"
  subnet_name         = "frontendhemu"
  resource_group_name = "hemurg"
  vnet_name           = "hemuvnet"
  address_prefixes    = ["10.0.1.0/24"]
}
module "forntend_public_ip" {
  depends_on          = [module.resource_group]
  source              = "../modules/azurerm_public_ip"
  public_ip_name      = "frontendip"
  resource_group_name = "hemurg"
  location            = "Central India"
  allocation_method   = "Static"
}
module "frontend_virtual_machine" {
  depends_on          = [module.resource_group, module.virtual_network, module.frontend_subnet, module.forntend_public_ip]
  source              = "../modules/azurerm_virtual_machine"
  nic_name            = "hemunic-frontend"
  location            = "Central India"
  resource_group_name = "hemurg"

  vm_name        = "frontendhemuvm"
  admin_password = "hemant@123"
  admin_username = "hemu0301"
  vm_size        = "Standard_B1s"
  publisher      = "Canonical"
  offer          = "0001-com-ubuntu-server-focal"
  sku            = "20_04-lts"
  subnet_name    = "frontendhemu"
  vnet_name      = "hemuvnet"
  public_ip_name = "frontendip"

}
module "backend_subnet" {
  depends_on          = [module.virtual_network]
  source              = "../modules/azurerm_subnet"
  subnet_name         = "backendhemu"
  resource_group_name = "hemurg"
  vnet_name           = "hemuvnet"
  address_prefixes    = ["10.0.2.0/24"]
}
module "backend_public_ip" {
  depends_on          = [module.resource_group]
  source              = "../modules/azurerm_public_ip"
  public_ip_name      = "backendip"
  resource_group_name = "hemurg"
  location            = "Central India"
  allocation_method   = "Static"
}
module "backend_virtual_machine" {
  depends_on          = [module.resource_group, module.virtual_network, module.backend_subnet, module.backend_public_ip]
  source              = "../modules/azurerm_virtual_machine"
  nic_name            = "hemunic-backend"
  location            = "Central India"
  resource_group_name = "hemurg"

  vm_name        = "backendhemuvm"
  admin_password = "hemant@123"
  admin_username = "hemu0301"
  vm_size        = "Standard_B1s"
  publisher      = "Canonical"
  offer          = "0001-com-ubuntu-server-focal"
  sku            = "20_04-lts"
  subnet_name    = "backendhemu"
  vnet_name      = "hemuvnet"
  public_ip_name = "backendip"

}