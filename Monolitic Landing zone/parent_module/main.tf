

module "resource_groups" {
  source = "../child_module/azurerm_resource_group"
  resource_groups =var.resource_groups
   
}

module "virtual_networks" {
  depends_on = [ module.resource_groups ]
  source = "../child_module/azurerm_virtual_network"
  virtual_networks = var.virtual_networks
}

module "subnets" {
  depends_on = [ module.virtual_networks]
  source = "../child_module/azurerm_subnet"
  subnets = var.subnets
  }

  
  module "public_ips" {
    depends_on = [ module.subnets ]
    source = "../child_module/azurerm_public_ip"
    public_ips = var.public_ips
    
  }
  
  module "virtual_machines" {
    depends_on = [ module.subnets,module.public_ips ]
  source = "../child_module/azurerm_virtual_machine"
  virtual_machines = var.virtual_machines
    
  }