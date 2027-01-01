output "nic_ids" {
    value = {
        for key, nic in  azurerm_network_interface.nic :
        key => nic.id
    }
}

output "nic_names" {

  value = {
    for key, nic in azurerm_network_interface.nic :
    key => nic.name
  }
}

output "private_ip_addresses" {

  value = {
    for key, nic in azurerm_network_interface.nic :
    key => nic.private_ip_address
  }
}