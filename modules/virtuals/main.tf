resource "azurerm_linux_virtual_machine" "myvm" {//(VM resource defined) 

  admin_username                                         = "azureuser"
  allow_extension_operations                             = true
  bypass_platform_safety_checks_on_user_schedule_enabled = false
  computer_name                                          = var.name_for_vm
  disable_password_authentication                        = true
  disk_controller_type                                   = "SCSI"
  encryption_at_host_enabled                             = false
  extensions_time_budget                                 = "PT1H30M"
  location                                               = "uksouth"
  max_bid_price                                          = -1
  name                                                   = var.name_for_vm
  network_interface_ids                                   = [var.nic_id]//creates the VM using the NIC id from main.tf
  patch_assessment_mode                                  = "ImageDefault"
  patch_mode                                             = "ImageDefault"
  priority                                               = "Regular"
  provision_vm_agent                                     = true
  resource_group_name                                    = "training-vm_group"
  secure_boot_enabled                                    = true
  size                                                   = "Standard_B1s"
  tags                                                   = {}
  vtpm_enabled                                           = true
  zone                                                   = "1"
  additional_capabilities {
    hibernation_enabled = false
    ultra_ssd_enabled   = false
  }
  admin_ssh_key {
    public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABgQDRLaemcbiDSN7jaQ9bsq2iEOJOJAnPYfA+NWOsT1yeO03jh6GLfeS8ExS/G2r4dWruWVnANsaXFOC4/cJ6H29zoOiSv4njPpbi7s1lnQuWm4Wpk5dwBFmzxNpcC8QU2H/uhpJzbD2I2nAFyQ1T46X9JgCZRQpliT0WposTVG9rZuzW8Yb9vx4sFsUI7zSSLcMJDvRT5wxQ37a1dX0Iwkl2HLpXv96SCqrLDeyKFllLNmPrYqNPXa8PUFDktV9E+UNadc4KTHw5PoPFA+gLWNRm3OmDCIR4VqnfbVXELk7YSfMLjJMcO8HnXJeKqzCVasT7atOoCTyV1A9gUXcpXdYoIgMLjEUWxS7iQnp+4jW8MxJl4ntDkWfDT/Y2mWeUIvyAOfL4sF1EIM02FmH5MAy4luBLIlFt5osj0zIhmeWXKaGKFW3dWHZrB8AmoEB42Edo5nKW3TdASqbASfYsn7G+hqmgizPg3nSLTz46ALMxVfyDu+gLb/sZY73KUueOT4U= generated-by-azure"
    username   = "azureuser"
  }
  boot_diagnostics {
    storage_account_uri = ""
  }
  os_disk {
  caching              = "ReadWrite"
  disk_size_gb         = 30
  storage_account_type = "Premium_LRS"
  write_accelerator_enabled = false
}
  source_image_reference {
    offer     = "ubuntu-24_04-lts"
    publisher = "canonical"
    sku       = "server"
    version   = "latest"
  }

}
