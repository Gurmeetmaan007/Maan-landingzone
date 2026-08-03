variable "virtual_machines" {
  
}

data "azurerm_subnet" "subnets" {
    for_each = var.virtual_machines
  name                 = each.value.nic_subnet_name
  virtual_network_name = each.value.nic_virtual_network_name
  resource_group_name  = each.value.nic_resource_group_name
}

data "azurerm_public_ip" "public_ips" {
    for_each = var.virtual_machines
  name                = each.value.nic_public_ip_name
  resource_group_name = each.value.nic_resource_group_name
}

resource "azurerm_network_interface" "nic" {
    for_each = var.virtual_machines
  name                = each.value.nic_name
  location            = each.value.nic_location
  resource_group_name = each.value.nic_resource_group_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = data.azurerm_subnet.subnets[each.key].id
    public_ip_address_id = data.azurerm_public_ip.public_ips[each.key].id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_linux_virtual_machine" "virtual_machine"{
    
 for_each = var.virtual_machines
  name                = each.value.vm_name
  resource_group_name = each.value.nic_resource_group_name
  location            = each.value.nic_location
  size                = each.value.vm_size
  admin_username      = each.value.admin_username
  admin_password     = each.value.admin_password
  disable_password_authentication =false

  network_interface_ids = [
    azurerm_network_interface.nic[each.key].id
  ]


  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = each.value.publisher
    offer     = each.value.offer
    sku       = each.value.sku
    version   = each.value.version
  }
}