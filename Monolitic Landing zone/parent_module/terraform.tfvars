resource_groups= {
    resource_group1 ={
    name = "maan_rg"
    location = "West Europe"
    }
     resource_group2 ={
    name = "maan_rg"
    location = "West Europe"
    }
    
}

virtual_networks ={
 virtual_network1 ={
  name                = "maan_vnet"
  location            = "West Europe"
  resource_group_name = "maan_rg"
  address_space       = ["10.0.0.0/16"]
}
}

subnets = {
    snet1= {
     name                 = "frontend_subnet"
     resource_group_name  = "maan_rg"
     virtual_network_name = "maan_vnet"
     address_prefixes     = ["10.0.1.0/24"]
    }

      snet2= {
     name                 = "backend_subnet"
     resource_group_name  = "maan_rg"
     virtual_network_name = "maan_vnet"
     address_prefixes     = ["10.0.2.0/24"]
    }

    }

    public_ips = {
        public_ip1 ={
         name                = "frontendpublicip"
         resource_group_name = "maan_rg"
         location            = "West Europe"
         allocation_method   = "Static"
    }
      public_ip2 ={
          name                = "backendpublicip"
         resource_group_name = "maan_rg"
         location            = "West Europe"
         allocation_method   = "Static"
      }
    }
 
 virtual_machines = {

  vm1= {
  nic_name = "frontend_vm_nic"
  nic_location = "West Europe"
  nic_resource_group_name = "maan_rg"
  nic_subnet_name ="frontend_subnet"
   nic_virtual_network_name ="maan_vnet"
   nic_public_ip_name ="frontendpublicip"
  vm_name                = "frontend-vm"
  vm_size                = "Standard_D2s_v3"
  admin_username      = "devopsadmin"
  admin_password     = "Maan@1234"
  publisher =      "Canonical"
  offer = "0001-com-ubuntu-server-jammy"
  sku = "22_04-lts"
  version = "latest"
  
    }

  vm2 = {

  nic_name = "backend_vm_nic"
  nic_location = "West Europe"
  nic_resource_group_name = "maan_rg"
  nic_subnet_name ="backend_subnet"
   nic_virtual_network_name ="maan_vnet"
   nic_public_ip_name ="backendpublicip"
  vm_name                = "backend-vm"
  vm_size                = "Standard_D2s_v3"
  admin_username      = "devopsmaanadmin"
  admin_password     = "Maan@1234"
  publisher =      "Canonical"
  offer = "0001-com-ubuntu-server-jammy"
  sku = "22_04-lts"
  version = "latest"
  }

 }