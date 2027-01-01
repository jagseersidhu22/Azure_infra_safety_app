output "vm_ids" {

  description = "Map of Virtual Machine IDs"

  value = {
    for key, vm in azurerm_linux_virtual_machine.vm :
    key => vm.id
  }
}

output "vm_names" {

  value = {
    for key, vm in azurerm_linux_virtual_machine.vm :
    key => vm.name
  }
}

output "vm_private_ips" {

  value = {
    for key, vm in azurerm_linux_virtual_machine.vm :
    key => vm.private_ip_address
  }
}