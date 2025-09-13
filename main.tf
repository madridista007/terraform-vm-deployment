data "azurerm_subnet" "existing_subnet" {//looks up existing subnet and vnet using data block
  name                 = "snet-uksouth-1"
  virtual_network_name = "vnet-uksouth"
  resource_group_name  = "training-vm_group"
}

resource "azurerm_network_interface" "nic_vm1" {//creates a network interface to that subnet
  name                = "training-vm1-nic"
  location            = "uksouth"
  resource_group_name = "training-vm_group"

  ip_configuration {
    name                          = "internal"
    subnet_id                     = data.azurerm_subnet.existing_subnet.id
    private_ip_address_allocation = "Dynamic"
  }
}

module "vm1" {//Creates NIC and calls the VM module, passing name_for_vm and nic_id
  source = "./modules/virtuals"
  name_for_vm = var.vm_name//This passes the value of var.vm_name from parent variables.tf
  //now inside the module, var.name_for_vm will be "training-vm1" as defined in variables.tf
  nic_id  = azurerm_network_interface.nic_vm1.id
}//Creates NIC, looks up subnet, calls VM module
